// One-time bulk downloader for card artwork.
// The app no longer calls any image API at runtime: every card's cropped artwork is stored
// under public/card-images/cards_cropped/<id>.jpg and served by the local server.
//
// Usage: node scripts/download-card-images.js [--force] [--orig] [--width=320] [--quality=76]
//   --force    re-download images that already exist
//   --orig     keep the original 624x624 files (about 2.4 GB; resized files are ~280 MB)
//   --width    square size in pixels (default 320)
//   --quality  JPEG quality 1-100 (default 76)
//
// Requires: Node 20+ (global fetch). Resizing uses `sharp` when installed; without it the
// original JPEG is saved unchanged.

import { existsSync, mkdirSync, readFileSync } from 'fs';
import { writeFile, rename } from 'fs/promises';
import { dirname, resolve } from 'path';
import { fileURLToPath } from 'url';

const ROOT = resolve(dirname(fileURLToPath(import.meta.url)), '..');
const SOURCE = 'https://images.ygoprodeck.com/images/cards_cropped';
const FULL_CARD = 'https://images.ygoprodeck.com/images/cards'; // fallback for cards without cropped art
const OUT_DIR = resolve(ROOT, 'public/card-images/cards_cropped');

const args = new Set(process.argv.slice(2));
const FORCE = args.has('--force');
const KEEP_ORIGINAL = args.has('--orig');
const argValue = (name, fallback) => {
  const hit = [...args].find((a) => a.startsWith(`--${name}=`));
  return hit ? Number(hit.split('=')[1]) : fallback;
};
const WIDTH = argValue('width', 320);
const QUALITY = argValue('quality', 76);

const CONCURRENCY = 6;
const MIN_GAP_MS = 60; // ~16 requests per second (the source allows about 20)

let sharp = null;
if (!KEEP_ORIGINAL) {
  try { sharp = (await import('sharp')).default; } catch { console.warn('[images] sharp not installed — saving original size'); }
}

const cardData = JSON.parse(readFileSync(resolve(ROOT, 'src/game/card-data.json'), 'utf8'));
const ids = (cardData.data || []).map((c) => String(c.id));
mkdirSync(OUT_DIR, { recursive: true });

let slot = 0;
const wait = (ms) => new Promise((r) => setTimeout(r, ms));
async function throttle() {
  slot = Math.max(Date.now(), slot + MIN_GAP_MS);
  const delay = slot - Date.now();
  if (delay > 0) await wait(delay);
}

async function getImage(url) {
  await throttle();
  const res = await fetch(url, { signal: AbortSignal.timeout(30000) });
  if (!res.ok) return null;
  const type = res.headers.get('content-type') || '';
  if (!type.startsWith('image/')) return null;
  return Buffer.from(await res.arrayBuffer());
}

async function fetchOne(id) {
  let buf = await getImage(`${SOURCE}/${id}.jpg`);
  let fromFull = false;
  if (!buf) {
    // some cards have no cropped art at the source: cut the art box out of the full card image
    buf = await getImage(`${FULL_CARD}/${id}.jpg`);
    if (!buf) throw new Error('HTTP 404');
    fromFull = true;
  }
  if (sharp) {
    if (fromFull) {
      const meta = await sharp(buf).metadata();
      const side = Math.round(meta.width * 0.77);
      buf = await sharp(buf).extract({
        left: Math.round(meta.width * 0.115), top: Math.round(meta.height * 0.19), width: side, height: side,
      }).toBuffer();
    }
    buf = await sharp(buf).resize(WIDTH, WIDTH, { fit: 'cover' }).jpeg({ quality: QUALITY, mozjpeg: true }).toBuffer();
  }
  const file = resolve(OUT_DIR, `${id}.jpg`);
  await writeFile(`${file}.part`, buf);
  await rename(`${file}.part`, file);
  return buf.length;
}

const missing = ids.filter((id) => FORCE || !existsSync(resolve(OUT_DIR, `${id}.jpg`)));
console.log(`[images] ${ids.length - missing.length}/${ids.length} present, ${missing.length} to download -> ${OUT_DIR}`);

let next = 0, done = 0, failed = 0, bytes = 0, streak = 0;
const failures = [];
const started = Date.now();

async function worker() {
  while (next < missing.length && streak < 40) {
    const id = missing[next++];
    try {
      bytes += await fetchOne(id);
      done++; streak = 0;
    } catch (error) {
      failed++; streak++;
      failures.push({ id, error: String(error.message || error) });
    }
    if ((done + failed) % 250 === 0) {
      const rate = (done / Math.max(1, (Date.now() - started) / 1000)).toFixed(1);
      console.log(`[images] ${done + failed}/${missing.length}  ok=${done} failed=${failed}  ${(bytes / 1048576).toFixed(0)} MB  ${rate}/s`);
    }
    if (streak >= 40) { console.warn('[images] 40 failures in a row — stopping (source down or blocking). Run again later.'); return; }
  }
}

await Promise.all(Array.from({ length: CONCURRENCY }, () => worker()));
const minutes = ((Date.now() - started) / 60000).toFixed(1);
console.log(`[images] finished in ${minutes} min: ${done} downloaded, ${failed} failed, ${(bytes / 1048576).toFixed(0)} MB saved`);
if (failures.length) {
  console.log('[images] failures:', failures.slice(0, 20).map((f) => `${f.id}: ${f.error}`).join(', '));
  process.exitCode = 1;
}

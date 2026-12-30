// Local card art store. Every card image lives inside public/card-images (downloaded once by
// scripts/download-card-images.js). The server never calls an image API at runtime.
import { createReadStream, existsSync } from 'fs';
import { join, resolve } from 'path';

export const BASE = '/card-images';

export function createMirror({ dir, ids }) {
  const root = resolve(dir);
  const known = new Set(ids.map(String));
  const fileOf = (id) => join(root, 'cards_cropped', `${id}.jpg`);

  // GET /card-images/cards_cropped/:file — only files that are already on disk are served
  function serve(req, res) {
    const { folder, file } = req.params;
    const id = /^(\d+)\.jpg$/.exec(file)?.[1];
    const notFound = () => { res.statusCode = 404; res.end(); };
    if (folder !== 'cards_cropped' || !known.has(id)) return notFound();
    const path = fileOf(id);
    if (!existsSync(path)) return notFound();
    res.setHeader('Content-Type', 'image/jpeg');
    res.setHeader('Cache-Control', 'public, max-age=2592000, immutable');
    createReadStream(path).on('error', () => res.destroy()).pipe(res);
  }

  // Reports how many card images are on disk. No network access.
  function sync() {
    const missing = [...known].filter((id) => !existsSync(fileOf(id)));
    const present = known.size - missing.length;
    console.log(`[images] ${present}/${known.size} card images on disk` +
      (missing.length ? `, ${missing.length} missing — run: node scripts/download-card-images.js` : ''));
    return { present, missing: missing.length };
  }

  return { serve, sync };
}

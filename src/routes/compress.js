// gzip for static files and API JSON with Node's zlib (no new dependency)
import { gzipSync, brotliCompressSync, constants } from 'zlib';
import { statSync, readFileSync } from 'fs';
import { resolve, extname, sep } from 'path';

const TYPES = { '.js': 'application/javascript', '.css': 'text/css', '.json': 'application/json', '.svg': 'image/svg+xml', '.html': 'text/html' };
const cache = new Map();
const accepts = (req) => /\bgzip\b/.test(req.headers['accept-encoding'] || '');

// Sends `file` gzipped. Returns false when the caller should serve it the normal way.
export function sendGzip(req, res, file, cacheControl) {
  const type = TYPES[extname(file).toLowerCase()];
  const br = /\bbr\b/.test(req.headers['accept-encoding'] || '');
  if (!type || !(br || accepts(req))) return false;
  const enc = br ? 'br' : 'gzip';
  let st;
  try { st = statSync(file); } catch { return false; }
  if (!st.isFile()) return false;
  const tag = `W/"${enc}-${st.size}-${Math.floor(st.mtimeMs)}"`;
  res.setHeader('Cache-Control', cacheControl);
  res.setHeader('Vary', 'Accept-Encoding');
  res.setHeader('ETag', tag);
  if (req.headers['if-none-match'] === tag) { res.statusCode = 304; res.end(); return true; }
  const key = `${enc}:${file}`;
  let hit = cache.get(key);
  if (!hit || hit.tag !== tag) {
    const raw = readFileSync(file);
    const body = br ? brotliCompressSync(raw, { params: { [constants.BROTLI_PARAM_QUALITY]: 9 } }) : gzipSync(raw, { level: 9 });
    cache.set(key, (hit = { tag, body }));
  }
  res.setHeader('Content-Type', `${type}; charset=utf-8`);
  res.setHeader('Content-Encoding', enc);
  res.setHeader('Content-Length', hit.body.length);
  res.end(req.method === 'HEAD' ? undefined : hit.body);
  return true;
}

export function staticGzip(root) {
  return (req, res, next) => {
    if (req.method !== 'GET' && req.method !== 'HEAD') return next();
    let rel;
    try { rel = decodeURIComponent(req.path === '/' ? '/index.html' : req.path); } catch { return next(); }
    const file = resolve(root, '.' + rel);
    if (!file.startsWith(root + sep) || /(^|[\\/])\./.test(rel.slice(1))) return next();
    // ?v= URLs change on every release, so the browser may keep them for good
    const cc = req.query.v && /\.(js|css)$/.test(rel) ? 'public, max-age=31536000, immutable'
      : rel.endsWith('.svg') ? 'public, max-age=86400' : 'no-cache';
    if (!sendGzip(req, res, file, cc)) next();
  };
}

export function jsonGzip(req, res, next) {
  if (!accepts(req)) return next();
  const json = res.json.bind(res);
  res.json = (body) => {
    const text = JSON.stringify(body);
    if (!text || text.length < 1400) return json(body);
    res.setHeader('Content-Type', 'application/json; charset=utf-8');
    res.setHeader('Content-Encoding', 'gzip');
    res.setHeader('Vary', 'Accept-Encoding');
    return res.send(gzipSync(text, { level: 4 }));
  };
  next();
}

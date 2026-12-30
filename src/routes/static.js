import express from 'express';
import { resolve, extname } from 'path';
import { PROJECT_ROOT } from '../config.js';

import { sendGzip, staticGzip } from './compress.js';

const PUBLIC_DIR = resolve(PROJECT_ROOT, 'public');
const router = express.Router();

// The protobuf descriptor has ONE source of truth (src/websocket) so the client and
// server can never drift apart. It must be registered before express.static.
router.get('/protobuf-descriptor.json', (req, res) => {
  res.setHeader('Cache-Control', 'no-cache');
  res.sendFile(resolve(PROJECT_ROOT, 'src/websocket/protobuf-descriptor.json'));
});

// Third-party browser libraries are served from node_modules (no CDN dependency at runtime).
const VENDOR_FILES = {
  '/vendor/fa/css/all.min.css': 'node_modules/@fortawesome/fontawesome-free/css/all.min.css',
  '/vendor/protobuf.min.js': 'node_modules/protobufjs/dist/protobuf.min.js',
  '/vendor/three.min.js': 'node_modules/three/build/three.min.js',
};
// Font Awesome webfonts (referenced as ../webfonts/* by its CSS)
router.use('/vendor/fa/webfonts', express.static(resolve(PROJECT_ROOT, 'node_modules/@fortawesome/fontawesome-free/webfonts'), { maxAge: '7d', index: false }));
router.get(Object.keys(VENDOR_FILES), (req, res) => {
  const file = resolve(PROJECT_ROOT, VENDOR_FILES[req.path]);
  if (sendGzip(req, res, file, 'public, max-age=604800')) return;
  res.setHeader('Cache-Control', 'public, max-age=604800');
  res.sendFile(file);
});

router.use(staticGzip(PUBLIC_DIR));

// express.static normalises paths and refuses traversal outside PUBLIC_DIR.
// (The previous hand-rolled handler joined req.path directly and served ../src/*.js)
router.use(
  express.static(PUBLIC_DIR, {
    index: false,
    dotfiles: 'ignore',
    etag: true,
    lastModified: true,
    setHeaders: (res, filePath) => {
      const ext = extname(filePath).toLowerCase();
      if (['.js', '.css', '.html', '.json'].includes(ext)) {
        // Revalidate every time (cheap 304 thanks to ETag) instead of no-store.
        res.setHeader('Cache-Control', 'no-cache');
      } else {
        res.setHeader('Cache-Control', 'public, max-age=86400');
      }
    },
  })
);

// SPA fallback: only for page navigations, never for missing files / API calls.
router.get('*', (req, res) => {
  if (req.path.startsWith('/api/') || req.path === '/ws' || extname(req.path)) {
    return res.status(404).json({ success: false, error: 'Not found' });
  }
  res.setHeader('Cache-Control', 'no-cache');
  res.sendFile(resolve(PUBLIC_DIR, 'index.html'));
});

export { router as staticRouter };

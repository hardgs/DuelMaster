import { createMirror, BASE } from './images/mirror.js';
import express from 'express';
import { createServer } from 'http';
import { WebSocketServer } from 'ws';
import cookieParser from 'cookie-parser';
import cors from 'cors';

import { config } from './config.js'; // also loads .env (must be the first app import)
import { initializeDatabase, saveDatabase, getDbInstance } from './database/init.js';
import { cleanupSessions } from './auth/jwt.js';
import { authMiddleware, requireAuth, rateLimit } from './auth/middleware.js';
import { handleLogin, handleRegister, handleGuest, handleRefresh, handleLogout, handleMe } from './auth/login.js';
import { jsonGzip } from './routes/compress.js';
import { staticRouter } from './routes/static.js';
import { WebSocketHandler } from './websocket/handler.js';
import { callApi } from './websocket/rpc.js';
import { loadScripts } from './game/scripting/registry.js';

function originAllowed(origin, host) {
  if (!origin) return true; // non-browser clients
  try {
    const o = new URL(origin);
    return o.host === host || config.cors.origins.includes(o.origin);
  } catch {
    return false;
  }
}

export async function startServer() {
  await initializeDatabase();
  await loadScripts(); // compiled card scripts (Lua -> JS happens at build time)

  const app = express();
  app.use(jsonGzip);

  // tells the page where card images come from (always the local copy in public/card-images)
  app.get('/img-config.js', (req, res) => {
    res.type('js').set('Cache-Control', 'no-cache').send(`window.DM_IMG='${BASE}';`);
  });
  {
    const rows = getDbInstance().exec('SELECT id FROM cards')[0]?.values || [];
    const mirror = createMirror({ dir: config.images.dir, ids: rows.map((r) => r[0]) });
    app.get('/card-images/:folder/:file', mirror.serve);
    mirror.sync();
  }
  app.disable('x-powered-by');
  if (config.trustProxy) app.set('trust proxy', config.trustProxy === 'true' ? 1 : config.trustProxy);

  // Basic security headers
  app.use((req, res, next) => {
    res.setHeader('X-Content-Type-Options', 'nosniff');
    res.setHeader('X-Frame-Options', 'DENY');
    res.setHeader('Referrer-Policy', 'strict-origin-when-cross-origin');
    next();
  });

  // The SPA is same-origin, so CORS is only enabled for explicitly listed origins
  // (before: origin "*" together with credentials, which browsers reject anyway)
  if (config.cors.origins.length) app.use(cors({ origin: config.cors.origins, credentials: true }));

  app.use(express.json({ limit: '100kb' })); // 10mb of JSON for a deck editor was far too generous
  app.use(cookieParser());
  app.use(rateLimit());
  app.use(authMiddleware);

  app.get('/health', (req, res) => res.json({ status: 'ok', timestamp: new Date().toISOString() }));

  // Credential endpoints get a much stricter limit (brute force / mass account creation)
  const authLimiter = rateLimit({ maxRequests: config.rateLimit.authMaxRequests, skipStatic: false });
  app.post('/api/auth/login', authLimiter, handleLogin);
  app.post('/api/auth/register', authLimiter, handleRegister);
  app.post('/api/auth/guest', authLimiter, handleGuest);
  app.post('/api/auth/refresh', handleRefresh);
  app.post('/api/auth/logout', handleLogout);
  app.get('/api/auth/me', requireAuth, handleMe);

  // HTTP fallback for the RPC API: the client prefers the WebSocket, but when a proxy or
  // firewall blocks /ws (or the socket is reconnecting) every /api/* call still works over HTTP.
  app.all('/api/*', async (req, res) => {
    const route = `${req.method} ${req.originalUrl.slice(4)}`; // strip the /api prefix, keep the query
    const result = await callApi(
      { user: req.user, host: req.headers.host || 'localhost', secure: req.protocol === 'https' },
      route,
      req.method === 'GET' ? null : req.body
    );
    res.status(result.status).json(result.data ?? { success: false, error: 'Not found' });
  });
  app.use('/api', (req, res) => res.status(404).json({ success: false, error: 'Use the WebSocket API' }));
  app.use(staticRouter);

  // Malformed JSON etc. -> clean JSON error instead of an HTML stack trace
  // eslint-disable-next-line no-unused-vars
  app.use((err, req, res, next) => {
    if (err.type === 'entity.parse.failed') return res.status(400).json({ success: false, error: 'Invalid JSON' });
    if (err.type === 'entity.too.large') return res.status(413).json({ success: false, error: 'Request too large' });
    console.error('Unhandled error:', err);
    res.status(500).json({ success: false, error: 'Internal server error' });
  });

  const server = createServer(app);
  const wss = new WebSocketServer({
    server,
    path: '/ws',
    maxPayload: config.ws.maxPayload,
    // Cross-site WebSocket hijacking protection
    verifyClient: ({ origin, req }) => originAllowed(origin, req.headers.host),
  });
  new WebSocketHandler(wss);

  const sessionSweep = setInterval(() => cleanupSessions().catch(() => {}), 60 * 60 * 1000);
  sessionSweep.unref();

  await new Promise((resolve) => server.listen(config.port, config.host, resolve));
  console.log(`Duel Master running on http://${config.host}:${config.port}  (db: ${config.database.path})`);

  let shuttingDown = false;
  const shutdown = (signal) => {
    if (shuttingDown) return;
    shuttingDown = true;
    console.log(`${signal} received, shutting down...`);
    for (const client of wss.clients) client.close(1001, 'Server shutting down');
    server.close(() => {
      saveDatabase();
      getDbInstance()?.close();
      process.exit(0);
    });
    setTimeout(() => { saveDatabase(); process.exit(0); }, 5000).unref(); // don't hang on open sockets
  };
  process.on('SIGTERM', () => shutdown('SIGTERM'));
  process.on('SIGINT', () => shutdown('SIGINT'));

  return { app, server, wss };
}

startServer().catch((err) => {
  console.error('Failed to start server:', err);
  process.exit(1);
});

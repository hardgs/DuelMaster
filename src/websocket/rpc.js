// Runs the former REST routes (src/routes/api.js) for a WebSocket client.
// The router stays the single implementation of decks/shop/profile/history/invites, but it is no
// longer mounted on HTTP: the only way to reach it is an authenticated WebSocket RPC message.
import { apiRouter } from '../routes/api.js';

const ROUTE_RE = /^(GET|POST|PUT|DELETE) (\/[A-Za-z0-9_\-/.]*)(\?\S*)?$/;

export function callApi({ user, host, secure }, route, body) {
  const match = ROUTE_RE.exec(route || '');
  if (!match) return Promise.resolve({ status: 400, data: { success: false, error: 'Invalid route' } });
  const [, method, path, search = ''] = match;

  return new Promise((resolve) => {
    let finished = false;
    const done = (status, data) => { if (!finished) { finished = true; resolve({ status, data }); } };

    const req = {
      method,
      url: path + search,
      originalUrl: path + search,
      path,
      query: Object.fromEntries(new URLSearchParams(search.slice(1))),
      body: body && typeof body === 'object' ? body : {},
      params: {},
      user,
      protocol: secure ? 'https' : 'http',
      headers: { host },
      get: (name) => (name.toLowerCase() === 'host' ? host : undefined),
    };
    const res = {
      statusCode: 200,
      status(code) { this.statusCode = code; return this; },
      setHeader() { return this; },
      json(data) { done(this.statusCode, data); return this; },
    };

    try {
      apiRouter.handle(req, res, (err) => {
        if (err) { console.error('[rpc]', route, err); done(500, { success: false, error: 'Internal server error' }); }
        else done(404, { success: false, error: 'Not found' });
      });
    } catch (err) {
      console.error('[rpc]', route, err);
      done(500, { success: false, error: 'Internal server error' });
    }
  });
}

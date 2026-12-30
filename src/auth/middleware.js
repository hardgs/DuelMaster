import { verifyAccessToken, extractToken } from './jwt.js';
import { config } from '../config.js';

// Auth middleware - adds req.user if a valid access token is present (header or cookie)
export function authMiddleware(req, res, next) {
  const token = extractToken(req.headers.authorization) || req.cookies?.access_token;
  req.user = null;

  if (token) {
    const decoded = verifyAccessToken(token);
    if (decoded) {
      req.user = { id: decoded.userId, username: decoded.username };
    }
  }
  next();
}

export function requireAuth(req, res, next) {
  if (!req.user) {
    return res.status(401).json({ success: false, error: 'Authentication required' });
  }
  next();
}

// Fixed-window-ish rate limiter keyed by IP (+ optional bucket name).
// Each limiter owns its own map so the strict auth limiter and the general one don't mix.
export function rateLimit({
  windowMs = config.rateLimit.windowMs,
  maxRequests = config.rateLimit.maxRequests,
  skipStatic = true,
} = {}) {
  const hits = new Map(); // ip -> number[]

  const sweep = setInterval(() => {
    const cutoff = Date.now() - windowMs;
    for (const [key, times] of hits) {
      const valid = times.filter((t) => t > cutoff);
      if (valid.length === 0) hits.delete(key);
      else hits.set(key, valid);
    }
  }, windowMs);
  sweep.unref();

  return (req, res, next) => {
    if (skipStatic && !req.path.startsWith('/api/')) return next();

    const ip = req.ip || req.socket?.remoteAddress || 'unknown';
    const now = Date.now();
    const times = (hits.get(ip) || []).filter((t) => t > now - windowMs);
    times.push(now);
    hits.set(ip, times);

    if (times.length > maxRequests) {
      res.setHeader('Retry-After', Math.ceil(windowMs / 1000));
      return res.status(429).json({ success: false, error: 'Too many requests, slow down' });
    }
    next();
  };
}

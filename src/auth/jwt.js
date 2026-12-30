import jwt from 'jsonwebtoken';
import crypto from 'crypto';
import { config } from '../config.js';
import * as queries from '../database/queries.js';

export const TokenType = { ACCESS: 'access', REFRESH: 'refresh' };

const REFRESH_TTL_MS = 30 * 24 * 60 * 60 * 1000;
const ACCESS_TTL_MS = 15 * 60 * 1000;

export function generateAccessToken(user) {
  return jwt.sign(
    { userId: user.id, username: user.username, type: TokenType.ACCESS },
    config.jwt.secret,
    { expiresIn: config.jwt.accessTokenExpiry, algorithm: 'HS256' }
  );
}

const sha256 = (value) => crypto.createHash('sha256').update(value).digest('hex');

// Refresh token: random secret, only its hash is stored
export async function generateRefreshToken(userId) {
  const token = crypto.randomBytes(48).toString('hex');
  const sessionId = crypto.randomUUID();
  const expiresAt = Date.now() + REFRESH_TTL_MS;
  await queries.createSession(sessionId, userId, sha256(token), expiresAt);
  return { token, sessionId };
}

// Returns the decoded payload only for *access* tokens
export function verifyAccessToken(token) {
  try {
    const decoded = jwt.verify(token, config.jwt.secret, { algorithms: ['HS256'] });
    return decoded.type === TokenType.ACCESS ? decoded : null;
  } catch {
    return null;
  }
}

export async function verifyRefreshToken(sessionId, token) {
  if (typeof sessionId !== 'string' || typeof token !== 'string') return null;
  const session = await queries.getSession(sessionId);
  if (!session) return null;

  const a = Buffer.from(session.refresh_token_hash);
  const b = Buffer.from(sha256(token));
  if (a.length !== b.length || !crypto.timingSafeEqual(a, b)) return null;

  return { userId: session.user_id, sessionId };
}

// Rotates the refresh token: old session is deleted, a new one issued.
export async function refreshAccessToken(sessionId, refreshToken) {
  const verified = await verifyRefreshToken(sessionId, refreshToken);
  if (!verified) return null;

  const user = await queries.getUserAuthById(verified.userId);
  if (!user || user.is_banned) {
    await queries.deleteSession(sessionId);
    return null;
  }

  await queries.deleteSession(sessionId); // delete first so a replayed token can't be used twice
  const newRefresh = await generateRefreshToken(user.id);

  return {
    accessToken: generateAccessToken(user),
    refreshToken: newRefresh.token,
    sessionId: newRefresh.sessionId,
  };
}

export const revokeAllSessions = (userId) => queries.deleteUserSessions(userId);
export const revokeSession = (sessionId) => queries.deleteSession(sessionId);
export const cleanupSessions = () => queries.cleanupExpiredSessions();

export function extractToken(authHeader) {
  if (!authHeader || !authHeader.startsWith('Bearer ')) return null;
  return authHeader.slice(7);
}

// ---- Cookies -------------------------------------------------------------

const baseCookie = () => ({
  httpOnly: true,
  secure: config.isProd,
  sameSite: 'lax',
  path: '/',
});

export function setAuthCookies(res, { accessToken, refreshToken, sessionId }) {
  res.cookie('access_token', accessToken, { ...baseCookie(), maxAge: ACCESS_TTL_MS });
  res.cookie('refresh_token', refreshToken, { ...baseCookie(), maxAge: REFRESH_TTL_MS });
  res.cookie('session_id', sessionId, { ...baseCookie(), maxAge: REFRESH_TTL_MS });
}

export function clearAuthCookies(res) {
  for (const name of ['access_token', 'refresh_token', 'session_id']) {
    res.clearCookie(name, { path: '/' });
  }
}

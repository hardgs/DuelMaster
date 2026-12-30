import { registerUser, registerGuest, loginUser, loginOrCreate } from './register.js';
import {
  extractToken, verifyAccessToken, refreshAccessToken, revokeSession,
  setAuthCookies, clearAuthCookies,
} from './jwt.js';
import * as queries from '../database/queries.js';

function sessionResponse(res, status, result) {
  setAuthCookies(res, result);
  // Tokens stay in httpOnly cookies only; the JSON body never contains them so the
  // client can't leak them via localStorage / XSS.
  return res.status(status).json({ success: true, user: result.user, created: !!result.created });
}

export async function handleLogin(req, res) {
  try {
    const { username, email, password } = req.body || {};
    // Login only: an unknown account is created on the spot with the same credentials.
    const result = await loginOrCreate(username || email, password);
    if (!result.success) return res.status(401).json({ success: false, error: result.error });
    return sessionResponse(res, result.created ? 201 : 200, result);
  } catch (error) {
    console.error('Login error:', error);
    return res.status(500).json({ success: false, error: 'Internal server error' });
  }
}

export async function handleRegister(req, res) {
  try {
    const { username, email, password } = req.body || {};
    const result = await registerUser(username, email || '', password);
    if (!result.success) {
      const status = /taken|registered/.test(result.error) ? 409 : 400;
      return res.status(status).json({ success: false, error: result.error });
    }
    return sessionResponse(res, 201, result);
  } catch (error) {
    console.error('Register error:', error);
    return res.status(500).json({ success: false, error: 'Internal server error' });
  }
}

export async function handleGuest(req, res) {
  try {
    const result = await registerGuest();
    if (!result.success) return res.status(500).json({ success: false, error: result.error });
    return sessionResponse(res, 201, result);
  } catch (error) {
    console.error('Guest error:', error);
    return res.status(500).json({ success: false, error: 'Internal server error' });
  }
}

export async function handleRefresh(req, res) {
  try {
    const { refresh_token: refreshToken, session_id: sessionId } = req.cookies || {};
    if (!refreshToken || !sessionId) {
      return res.status(401).json({ success: false, error: 'No refresh token' });
    }

    const result = await refreshAccessToken(sessionId, refreshToken);
    if (!result) {
      clearAuthCookies(res);
      return res.status(401).json({ success: false, error: 'Invalid refresh token' });
    }

    setAuthCookies(res, result);
    return res.json({ success: true });
  } catch (error) {
    console.error('Refresh error:', error);
    return res.status(500).json({ success: false, error: 'Internal server error' });
  }
}

export async function handleLogout(req, res) {
  try {
    if (req.cookies?.session_id) await revokeSession(req.cookies.session_id);
    clearAuthCookies(res);
    return res.json({ success: true });
  } catch (error) {
    console.error('Logout error:', error);
    return res.status(500).json({ success: false, error: 'Internal server error' });
  }
}

export async function handleMe(req, res) {
  try {
    const token = extractToken(req.headers.authorization) || req.cookies?.access_token;
    const decoded = token && verifyAccessToken(token);
    if (!decoded) return res.status(401).json({ success: false, error: 'Not authenticated' });

    const user = await queries.getUserById(decoded.userId);
    if (!user) return res.status(401).json({ success: false, error: 'User not found' });

    const titles = await queries.getUserTitles(user.id);
    const stats = await queries.getUserStats(user.id);

    return res.json({
      success: true,
      user: {
        ...user,
        isGuest: user.username.startsWith('Guest_'),
        titles,
        equipped_title: titles.find((t) => t.equipped) || null,
        stats,
      },
    });
  } catch (error) {
    console.error('Me error:', error);
    return res.status(500).json({ success: false, error: 'Internal server error' });
  }
}

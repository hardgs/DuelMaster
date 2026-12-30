import bcrypt from 'bcryptjs';
import crypto from 'crypto';
import * as queries from '../database/queries.js';
import { generateAccessToken, generateRefreshToken } from './jwt.js';

const SALT_ROUNDS = 12;
// Pre-computed hash used to keep login timing constant when the account doesn't exist
const DUMMY_HASH = bcrypt.hashSync('dummy-password-for-timing', SALT_ROUNDS);

const EMAIL_RE = /^[^\s@]+@[^\s@]+\.[^\s@]{2,}$/;
const USERNAME_RE = /^[a-zA-Z0-9_]+$/;
export const GUEST_PREFIX = 'Guest_';

const isString = (v) => typeof v === 'string';

export function validateRegistration(username, email, password) {
  if (!isString(username) || !isString(password) || !username || !password || (email && !isString(email))) {
    return 'All fields are required';
  }
  if (username.length < 3 || username.length > 20) return 'Username must be 3-20 characters';
  if (!USERNAME_RE.test(username)) return 'Username can only contain letters, numbers, and underscores';
  if (username.toLowerCase().startsWith(GUEST_PREFIX.toLowerCase())) return 'Usernames starting with "Guest_" are reserved';
  if (email && (email.length > 254 || !EMAIL_RE.test(email))) return 'Please enter a valid email address';
  if (password.length < 8) return 'Password must be at least 8 characters';
  if (password.length > 72) return 'Password must be at most 72 characters'; // bcrypt ignores everything after 72 bytes
  return null;
}

async function issueSession(user) {
  const accessToken = generateAccessToken(user);
  const { token: refreshToken, sessionId } = await generateRefreshToken(user.id);
  return { accessToken, refreshToken, sessionId };
}

const publicUser = (u) => ({
  id: u.id,
  username: u.username,
  email: u.email,
  avatar_url: u.avatar_url,
  coins: u.coins,
});

async function createAccount(username, email, password) {
  const passwordHash = await bcrypt.hash(password, SALT_ROUNDS);

  // Check + insert + starter content happen in one transaction, so there are no half-created
  // accounts and no race between two simultaneous registrations of the same name.
  let userId;
  try {
    userId = await queries.transaction(async (tx) => {
      if (tx.get('SELECT 1 AS x FROM users WHERE username = ? COLLATE NOCASE', [username])) {
        throw Object.assign(new Error('Username already taken'), { userFacing: true });
      }
      if (email && tx.get('SELECT 1 AS x FROM users WHERE email = ? COLLATE NOCASE', [email])) {
        throw Object.assign(new Error('Email already registered'), { userFacing: true });
      }
      tx.run('INSERT INTO users (username, email, password_hash) VALUES (?, ?, ?)', [username, email || null, passwordHash]);
      const id = tx.get('SELECT last_insert_rowid() AS id').id;
      await queries.giveStarterContent(tx, id);
      return id;
    });
  } catch (err) {
    if (err.userFacing) return { success: false, error: err.message };
    throw err;
  }

  const user = await queries.getUserById(userId);
  return { success: true, user: publicUser(user), ...(await issueSession(user)) };
}

export async function registerUser(username, email, password) {
  const error = validateRegistration(username, email, password);
  if (error) return { success: false, error };
  return createAccount(username.trim(), email.trim().toLowerCase(), password);
}

// Guests get a random password nobody knows (the old client used the fixed password
// "guest123456", so anyone could log into any guest account).
export async function registerGuest() {
  for (let attempt = 0; attempt < 5; attempt++) {
    const name = GUEST_PREFIX + crypto.randomBytes(4).toString('hex');
    const result = await createAccount(name, null, crypto.randomBytes(24).toString('hex'));
    if (result.success) return { ...result, user: { ...result.user, isGuest: true } };
  }
  return { success: false, error: 'Could not create a guest account, please try again' };
}

export async function loginUser(identifier, password) {
  if (!isString(identifier) || !isString(password) || !identifier || !password || password.length > 72 + 1024) {
    return { success: false, error: 'Invalid credentials' };
  }

  const found = await queries.getUserForLogin(identifier.trim());

  // Always run bcrypt so response time doesn't reveal whether the account exists
  const valid = await bcrypt.compare(password, found ? found.password_hash : DUMMY_HASH);
  if (!found || !valid) return { success: false, error: 'Invalid credentials' };

  if (found.is_banned) {
    return { success: false, error: `Account banned: ${found.ban_reason || 'No reason provided'}` };
  }

  await queries.updateUserLogin(found.id);
  const user = await queries.getUserById(found.id);
  return { success: true, user: publicUser(user), ...(await issueSession(user)) };
}

// One-form login: sign in when the account exists, otherwise create it with the same username + password.
// (The product has no separate sign-up screen.)
export async function loginOrCreate(identifier, password) {
  if (!isString(identifier) || !isString(password) || !identifier.trim() || !password) {
    return { success: false, error: 'Invalid credentials' };
  }
  const name = identifier.trim();
  const found = await queries.getUserForLogin(name);
  if (found) {
    const result = await loginUser(name, password);
    return result.success ? { ...result, created: false } : result;
  }

  // Unknown account: create it now (username rules + password >= 8 characters still apply)
  const error = validateRegistration(name, '', password);
  if (error) return { success: false, error };
  const created = await createAccount(name, '', password);
  if (created.success) return { ...created, created: true };
  // A concurrent first login may have created the same name a moment ago: try to sign in instead
  if (/taken/i.test(created.error || '')) {
    const retry = await loginUser(name, password);
    return retry.success ? { ...retry, created: false } : { success: false, error: 'That username is already taken with another password' };
  }
  return created;
}

export async function changePassword(userId, currentPassword, newPassword) {
  if (!isString(currentPassword) || !isString(newPassword)) return { success: false, error: 'Invalid input' };
  const user = await queries.getUserPasswordHash(userId);
  if (!user) return { success: false, error: 'User not found' };

  if (!(await bcrypt.compare(currentPassword, user.password_hash))) {
    return { success: false, error: 'Current password is incorrect' };
  }
  if (newPassword.length < 8 || newPassword.length > 72) {
    return { success: false, error: 'New password must be 8-72 characters' };
  }

  const newHash = await bcrypt.hash(newPassword, SALT_ROUNDS);
  await queries.transaction(async (tx) => {
    tx.run('UPDATE users SET password_hash = ? WHERE id = ?', [newHash, userId]);
    tx.run('DELETE FROM sessions WHERE user_id = ?', [userId]);
  });
  return { success: true };
}

// Email is added later in account settings; the current password confirms it is the owner
export async function setEmail(userId, email, password) {
  const value = String(email || '').trim();
  if (value && (value.length > 254 || !EMAIL_RE.test(value))) return { success: false, error: 'Please enter a valid email address' };
  const user = await queries.transaction((tx) => tx.get('SELECT password_hash FROM users WHERE id = ?', [userId]));
  if (!user || !(await bcrypt.compare(String(password || ''), user.password_hash))) return { success: false, error: 'Wrong password' };
  return queries.transaction((tx) => {
    if (value && tx.get('SELECT 1 AS x FROM users WHERE email = ? COLLATE NOCASE AND id != ?', [value, userId])) return { success: false, error: 'Email already registered' };
    tx.run('UPDATE users SET email = ? WHERE id = ?', [value || null, userId]);
    return { success: true };
  });
}

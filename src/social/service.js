// Shared social service: friends, requests, conversations, direct messages and room invites.
// Used by both HTTP routes (src/routes/api.js) and WebSocket events, so business logic lives once.
import { runQuery, runQueryOne, runExec, transaction } from '../database/queries.js';
import { getSocialRuntime } from './runtime.js';

const MAX_MESSAGE = 1000;
const SEND_INTERVAL_MS = 1000;
const lastSend = new Map();

const httpError = (status, message) => Object.assign(new Error(message), { status });
const nowIso = () => new Date().toISOString();
const toId = (v) => {
  const n = typeof v === 'string' && /^-?\d+$/.test(v) ? parseInt(v, 10) : v;
  return Number.isInteger(n) ? n : null;
};
const pair = (a, b) => (a < b ? [a, b] : [b, a]);
const publicUser = (u) => ({ id: u.id, username: u.username, avatar_url: u.avatar_url || '/assets/avatars/default.png', online: !!getSocialRuntime().isOnline(u.id) });

export function checkSendRateLimit(userId) {
  const now = Date.now();
  if (now - (lastSend.get(userId) || 0) < SEND_INTERVAL_MS) return false;
  lastSend.set(userId, now);
  if (lastSend.size > 5000) {
    for (const [id, t] of lastSend) if (now - t > 60_000) lastSend.delete(id);
  }
  return true;
}

export function isFriend(a, b) {
  if (!a || !b || a === b) return false;
  const [low, high] = pair(a, b);
  return !!runQueryOne('SELECT 1 AS x FROM friendships WHERE user_low = ? AND user_high = ?', [low, high]);
}

export async function relation(me, other) {
  if (isFriend(me, other)) return 'friends';
  const out = runQueryOne("SELECT 1 AS x FROM friend_requests WHERE sender_id = ? AND recipient_id = ? AND status = 'pending'", [me, other]);
  if (out) return 'outgoing';
  const inc = runQueryOne("SELECT 1 AS x FROM friend_requests WHERE sender_id = ? AND recipient_id = ? AND status = 'pending'", [other, me]);
  if (inc) return 'incoming';
  return 'none';
}

export async function searchPlayers(me, q) {
  const text = String(q || '').trim().slice(0, 40);
  if (!text) return [];
  const byId = /^#?\d+$/.test(text) ? toId(text.replace('#', '')) : null;
  const rows = await runQuery(
    `SELECT id, username, avatar_url FROM users
     WHERE is_banned = 0 AND id != ? AND (username LIKE ? ESCAPE '\\' OR id = ?)
     ORDER BY CASE WHEN username = ? THEN 0 ELSE 1 END, username COLLATE NOCASE
     LIMIT 20`,
    [me, `%${text.replace(/[\\%_]/g, (c) => '\\' + c)}%`, byId ?? -1, text]
  );
  const out = [];
  for (const u of rows) {
    if (toId(u.id) === me) continue;
    out.push({ ...publicUser(u), relation: await relation(me, u.id) });
  }
  return out;
}

function requestRow(r, u, kind) {
  return {
    request_id: r.id,
    id: u.id,
    username: u.username,
    avatar_url: u.avatar_url || '/assets/avatars/default.png',
    online: !!getSocialRuntime().isOnline(u.id),
    created_at: r.created_at,
    ...(kind ? { kind } : {}),
  };
}

export async function listFriends(me) {
  const friends = await runQuery(
    `SELECT u.id, u.username, u.avatar_url FROM friendships f
     JOIN users u ON u.id = CASE WHEN f.user_low = ? THEN f.user_high ELSE f.user_low END
     WHERE f.user_low = ? OR f.user_high = ?
     ORDER BY u.username COLLATE NOCASE`,
    [me, me, me]
  );
  const incoming = await runQuery(
    `SELECT fr.*, u.id AS uid, u.username, u.avatar_url FROM friend_requests fr
     JOIN users u ON u.id = fr.sender_id
     WHERE fr.recipient_id = ? AND fr.status = 'pending' ORDER BY fr.created_at DESC`,
    [me]
  );
  const outgoing = await runQuery(
    `SELECT fr.*, u.id AS uid, u.username, u.avatar_url FROM friend_requests fr
     JOIN users u ON u.id = fr.recipient_id
     WHERE fr.sender_id = ? AND fr.status = 'pending' ORDER BY fr.created_at DESC`,
    [me]
  );
  return {
    friends: friends.map(publicUser),
    incoming: incoming.map((r) => requestRow(r, { id: r.uid, username: r.username, avatar_url: r.avatar_url }, 'received')),
    outgoing: outgoing.map((r) => requestRow(r, { id: r.uid, username: r.username, avatar_url: r.avatar_url }, 'sent')),
  };
}

export async function sendFriendRequest(me, otherRaw) {
  const other = toId(otherRaw);
  if (other === null) throw httpError(400, 'Unknown player');
  if (other === me) throw httpError(400, 'You cannot add yourself');
  const target = await runQueryOne('SELECT id FROM users WHERE id = ? AND is_banned = 0', [other]);
  if (!target) throw httpError(404, 'Unknown player');

  return transaction(async (tx) => {
    const [low, high] = pair(me, other);
    const already = tx.get('SELECT 1 AS x FROM friendships WHERE user_low = ? AND user_high = ?', [low, high]);
    if (already) return { status: 'friends', already: true };

    // reciprocal pending request -> accept both sides at once
    const incoming = tx.get("SELECT id FROM friend_requests WHERE sender_id = ? AND recipient_id = ? AND status = 'pending'", [other, me]);
    if (incoming) {
      const now = nowIso();
      tx.run("UPDATE friend_requests SET status = 'accepted', updated_at = ?, responded_at = ? WHERE id = ?", [now, now, incoming.id]);
      tx.run('INSERT OR IGNORE INTO friendships (user_low, user_high, created_at) VALUES (?, ?, ?)', [low, high, now]);
      return { status: 'friends', autoAccepted: true };
    }

    const outgoing = tx.get('SELECT id, status FROM friend_requests WHERE sender_id = ? AND recipient_id = ?', [me, other]);
    if (outgoing && outgoing.status === 'pending') return { status: 'outgoing', duplicate: true };
    const now = nowIso();
    if (outgoing) {
      tx.run("UPDATE friend_requests SET status = 'pending', created_at = ?, updated_at = ?, responded_at = NULL WHERE id = ?", [now, now, outgoing.id]);
    } else {
      tx.run("INSERT INTO friend_requests (sender_id, recipient_id, status, created_at, updated_at) VALUES (?, ?, 'pending', ?, ?)", [me, other, now, now]);
    }
    return { status: 'outgoing', created: true };
  });
}

export async function acceptFriendRequest(me, ref) {
  return transaction(async (tx) => {
    const req = findRequest(tx, me, ref, 'incoming');
    if (!req) throw httpError(404, 'Friend request not found');
    if (req.status !== 'pending' && req.status !== 'accepted') throw httpError(400, 'This request is no longer pending');
    const now = nowIso();
    tx.run("UPDATE friend_requests SET status = 'accepted', updated_at = ?, responded_at = ? WHERE id = ?", [now, now, req.id]);
    const [low, high] = pair(req.sender_id, req.recipient_id);
    tx.run('INSERT OR IGNORE INTO friendships (user_low, user_high, created_at) VALUES (?, ?, ?)', [low, high, now]);
    return { status: 'friends', userId: req.sender_id };
  });
}

export async function declineFriendRequest(me, ref) {
  return transaction(async (tx) => {
    const req = findRequest(tx, me, ref, 'incoming');
    if (!req) throw httpError(404, 'Friend request not found');
    if (req.status !== 'pending') throw httpError(400, 'This request is no longer pending');
    const now = nowIso();
    tx.run("UPDATE friend_requests SET status = 'declined', updated_at = ?, responded_at = ? WHERE id = ?", [now, now, req.id]);
    return { status: 'declined', userId: req.sender_id };
  });
}

export async function cancelFriendRequest(me, otherRaw) {
  const other = toId(otherRaw);
  if (other === null) throw httpError(400, 'Unknown player');
  const req = await runQueryOne("SELECT id, recipient_id FROM friend_requests WHERE sender_id = ? AND recipient_id = ? AND status = 'pending'", [me, other]);
  if (!req) throw httpError(404, 'Friend request not found');
  const now = nowIso();
  await runExec("UPDATE friend_requests SET status = 'cancelled', updated_at = ?, responded_at = ? WHERE id = ?", [now, now, req.id]);
  return { status: 'cancelled', userId: other };
}

export async function removeFriend(me, otherRaw) {
  const other = toId(otherRaw);
  if (other === null) throw httpError(400, 'Unknown player');
  const [low, high] = pair(me, other);
  const r = await runExec('DELETE FROM friendships WHERE user_low = ? AND user_high = ?', [low, high]);
  if (r.changes === 0) throw httpError(404, 'Not a friend');
  await runExec("UPDATE friend_requests SET status = 'cancelled', updated_at = ? WHERE status = 'pending' AND ((sender_id = ? AND recipient_id = ?) OR (sender_id = ? AND recipient_id = ?))", [nowIso(), me, other, other, me]);
  return { status: 'none', userId: other };
}

// ref may be a request id, or an object { requestId } / { userId }
function findRequest(tx, me, ref, direction) {
  const requestId = ref && typeof ref === 'object' ? toId(ref.requestId ?? ref.request_id) : toId(ref);
  const userId = ref && typeof ref === 'object' ? toId(ref.userId ?? ref.id) : null;
  if (userId !== null && userId !== undefined) {
    return direction === 'incoming'
      ? tx.get('SELECT * FROM friend_requests WHERE id = ? AND recipient_id = ? AND sender_id = ?', [requestId ?? -1, me, userId]) ||
        tx.get("SELECT * FROM friend_requests WHERE recipient_id = ? AND sender_id = ? ORDER BY id DESC LIMIT 1", [me, userId])
      : tx.get("SELECT * FROM friend_requests WHERE sender_id = ? AND recipient_id = ? ORDER BY id DESC LIMIT 1", [me, userId]);
  }
  if (requestId === null) return null;
  return direction === 'incoming'
    ? tx.get('SELECT * FROM friend_requests WHERE id = ? AND recipient_id = ?', [requestId, me])
    : tx.get('SELECT * FROM friend_requests WHERE id = ? AND sender_id = ?', [requestId, me]);
}

function inviteInfo(roomId, locked) {
  if (!roomId) return null;
  const info = getSocialRuntime().roomInfo(roomId) || {};
  return {
    roomId,
    locked: !!(info.locked ?? locked),
    state: info.state || 'gone',
    players: info.players ?? 0,
    maxPlayers: info.maxPlayers ?? 0,
  };
}

function mapMessage(row, me) {
  return {
    id: row.id,
    sender_id: row.sender_id,
    recipient_id: row.recipient_id,
    body: row.body || '',
    client_id: row.client_id || null,
    created_at: row.created_at,
    read_at: row.read_at || null,
    invite_room: row.invite_room || null,
    invite_locked: !!row.invite_locked,
    mine: row.sender_id === me,
    invite: row.invite_room ? inviteInfo(row.invite_room, row.invite_locked) : null,
  };
}

export async function listConversations(me) {
  const { friends } = await listFriends(me);
  const recent = await runQuery(
    `SELECT * FROM direct_messages WHERE sender_id = ? OR recipient_id = ? ORDER BY id DESC LIMIT 400`,
    [me, me]
  );
  const latest = new Map();
  const unread = new Map();
  for (const m of recent) {
    const peer = m.sender_id === me ? m.recipient_id : m.sender_id;
    if (!latest.has(peer)) latest.set(peer, m);
    if (m.recipient_id === me && !m.read_at) unread.set(peer, (unread.get(peer) || 0) + 1);
  }
  const conversations = friends.map((f) => {
    const last = latest.get(f.id);
    return {
      ...f,
      last_message: last ? {
        id: last.id, body: last.body, sender_id: last.sender_id,
        created_at: last.created_at, invite_room: last.invite_room || null, mine: last.sender_id === me,
      } : null,
      unread: unread.get(f.id) || 0,
    };
  }).sort((a, b) => {
    const ta = a.last_message?.created_at || '';
    const tb = b.last_message?.created_at || '';
    return tb.localeCompare(ta) || a.username.localeCompare(b.username);
  });
  const unreadTotal = [...unread.values()].reduce((n, x) => n + x, 0);
  return { conversations, unreadTotal };
}

export async function getMessages(me, peerRaw, { limit = 50, beforeId = null } = {}) {
  const peer = toId(peerRaw);
  if (peer === null || peer === me) throw httpError(400, 'Invalid player');
  if (!isFriend(me, peer)) throw httpError(403, 'You can message friends only');
  const user = await runQueryOne('SELECT id, username, avatar_url FROM users WHERE id = ?', [peer]);
  if (!user) throw httpError(404, 'Unknown player');
  const lim = Math.max(1, Math.min(parseInt(limit, 10) || 50, 100));
  const before = toId(beforeId);
  const rows = before
    ? await runQuery(
      `SELECT * FROM direct_messages
       WHERE ((sender_id = ? AND recipient_id = ?) OR (sender_id = ? AND recipient_id = ?)) AND id < ?
       ORDER BY id DESC LIMIT ?`,
      [me, peer, peer, me, before, lim + 1]
    )
    : await runQuery(
      `SELECT * FROM direct_messages
       WHERE (sender_id = ? AND recipient_id = ?) OR (sender_id = ? AND recipient_id = ?)
       ORDER BY id DESC LIMIT ?`,
      [me, peer, peer, me, lim + 1]
    );
  const hasMore = rows.length > lim;
  const messages = rows.slice(0, lim).reverse().map((m) => mapMessage(m, me));
  return { peer: publicUser(user), messages, hasMore };
}

export async function sendMessage(me, peerRaw, { body = '', clientId = null, invite = false } = {}) {
  const peer = toId(peerRaw);
  if (peer === null || peer === me) throw httpError(400, 'Invalid player');
  const user = await runQueryOne('SELECT id FROM users WHERE id = ? AND is_banned = 0', [peer]);
  if (!user) throw httpError(404, 'Unknown player');
  if (!isFriend(me, peer)) throw httpError(403, 'You can message friends only');

  let text = String(body ?? '').trim();
  let inviteRoom = null;
  let inviteLocked = 0;
  if (invite) {
    const roomId = getSocialRuntime().currentRoomOf(me);
    if (!roomId) throw httpError(400, 'Create or join a room first');
    const info = getSocialRuntime().roomInfo(roomId);
    if (!info || info.state === 'gone') throw httpError(400, 'That room is no longer available');
    if (info.state === 'started') throw httpError(400, 'That room already started');
    if (info.state === 'full') throw httpError(400, 'That room is full');
    inviteRoom = roomId;
    inviteLocked = info.locked ? 1 : 0;
    if (!text) text = 'Room invite';
  }
  if (!text && !inviteRoom) throw httpError(400, 'Message cannot be empty');
  if (text.length > MAX_MESSAGE) throw httpError(400, `Message must be ${MAX_MESSAGE} characters or fewer`);
  const cid = clientId ? String(clientId).slice(0, 80) : null;

  if (cid) {
    const existing = await runQueryOne('SELECT * FROM direct_messages WHERE sender_id = ? AND client_id = ?', [me, cid]);
    if (existing) return { message: mapMessage(existing, me), duplicate: true };
  }
  const now = nowIso();
  await runExec(
    `INSERT INTO direct_messages (sender_id, recipient_id, body, client_id, invite_room, invite_locked, created_at)
     VALUES (?, ?, ?, ?, ?, ?, ?)`,
    [me, peer, text, cid, inviteRoom, inviteLocked, now]
  );
  const last = await runQueryOne('SELECT last_insert_rowid() AS id');
  const row = await runQueryOne('SELECT * FROM direct_messages WHERE id = ?', [last.id]);
  return { message: mapMessage(row, me), duplicate: false };
}

export async function markRead(me, peerRaw, upToId = null) {
  const peer = toId(peerRaw);
  if (peer === null) throw httpError(400, 'Invalid player');
  const max = toId(upToId);
  const now = nowIso();
  if (max) {
    await runExec('UPDATE direct_messages SET read_at = ? WHERE recipient_id = ? AND sender_id = ? AND read_at IS NULL AND id <= ?', [now, me, peer, max]);
  } else {
    await runExec('UPDATE direct_messages SET read_at = ? WHERE recipient_id = ? AND sender_id = ? AND read_at IS NULL', [now, me, peer]);
  }
  const row = await runQueryOne('SELECT COUNT(*) AS n FROM direct_messages WHERE recipient_id = ? AND sender_id = ? AND read_at IS NULL', [me, peer]);
  return { peer, unread: row?.n || 0 };
}

export async function getUnreadTotal(me) {
  const row = await runQueryOne('SELECT COUNT(*) AS n FROM direct_messages WHERE recipient_id = ? AND read_at IS NULL', [me]);
  return row?.n || 0;
}

export async function getSocialState(me) {
  const [friendsState, conv] = await Promise.all([listFriends(me), listConversations(me)]);
  return { ...friendsState, conversations: conv.conversations, unreadTotal: conv.unreadTotal };
}

// Social backend tests: friend request states, migration from legacy friends, persistent DMs,
// pagination, unread/read state, idempotency and room invitations.   npm run test:social
import test from 'node:test';
import assert from 'node:assert/strict';
import { mkdtempSync, readFileSync, existsSync } from 'fs';
import { tmpdir } from 'os';
import { join } from 'path';
import initSqlJs from 'sql.js';

process.env.DB_PATH = join(mkdtempSync(join(tmpdir(), 'dm-social-')), 'social.db');
const init = await import('../src/database/init.js');
const queries = await import('../src/database/queries.js');
const service = await import('../src/social/service.js');
const { setSocialRuntime } = await import('../src/social/runtime.js');
const { ensureSocialSchema } = await import('../src/database/social-schema.js');
const { callApi } = await import('../src/websocket/rpc.js');
await init.initializeDatabase();

let seq = 0;
const online = new Set();
const rooms = new Map();
const notifications = [];
setSocialRuntime({
  isOnline: (id) => online.has(id),
  socketsOf: (id) => (online.has(id) ? [{}] : []),
  currentRoomOf: (id) => [...rooms.values()].find((r) => r.host === id)?.id || null,
  roomInfo: (id) => rooms.get(id) || { roomId: id, state: 'gone', locked: false, players: 0, maxPlayers: 0 },
  notify: (id, payload) => notifications.push({ id, payload }),
});

async function mkUser(name) {
  seq++;
  const username = `${name}${seq}`;
  const r = await queries.createUser(username, `${username}@test.local`, 'x');
  return { id: r.lastID, username };
}
const u1 = await mkUser('alice');
const u2 = await mkUser('bob');
const u3 = await mkUser('carol');
online.add(u2.id);

test('search players by username and ID', async () => {
  const byName = await service.searchPlayers(u1.id, 'bob');
  assert.ok(byName.some((u) => u.id === u2.id));
  assert.equal(byName.find((u) => u.id === u2.id).relation, 'none');
  const byId = await service.searchPlayers(u1.id, String(u3.id));
  assert.ok(byId.some((u) => u.id === u3.id));
  assert.ok(!byName.some((u) => u.id === u1.id), 'never returns yourself');
});

test('send request: outgoing, duplicate, self and unknown handling', async () => {
  const res = await service.sendFriendRequest(u1.id, u2.id);
  assert.equal(res.status, 'outgoing');
  const state = await service.getSocialState(u1.id);
  assert.ok(state.outgoing.some((u) => u.id === u2.id), 'outgoing request is exposed');
  assert.ok(!state.friends.some((u) => u.id === u2.id), 'pending is not an accepted friend');
  const dup = await service.sendFriendRequest(u1.id, u2.id);
  assert.equal(dup.duplicate, true);
  await assert.rejects(() => service.sendFriendRequest(u1.id, u1.id), /yourself/);
  await assert.rejects(() => service.sendFriendRequest(u1.id, 999999), /Unknown player/);
  const inc = await service.getSocialState(u2.id);
  assert.ok(inc.incoming.some((u) => u.id === u1.id));
});

test('recipient accepts: both see friend, online presence and can message', async () => {
  const res = await service.acceptFriendRequest(u2.id, { userId: u1.id });
  assert.equal(res.status, 'friends');
  const s1 = await service.getSocialState(u1.id);
  const s2 = await service.getSocialState(u2.id);
  assert.ok(s1.friends.some((u) => u.id === u2.id && u.online === true));
  assert.ok(s2.friends.some((u) => u.id === u1.id));
  assert.ok(!s1.outgoing.some((u) => u.id === u2.id));
  assert.ok(!s2.incoming.some((u) => u.id === u1.id));
});

test('direct messages: permissions, idempotency, persistence, pagination, unread and read state', async () => {
  await assert.rejects(() => service.sendMessage(u1.id, u3.id, { body: 'hi' }), /friends only/);
  await assert.rejects(() => service.getMessages(u1.id, u3.id), /friends only/);

  const first = await service.sendMessage(u1.id, u2.id, { body: 'hello bob', clientId: 'client-1' });
  assert.equal(first.message.body, 'hello bob');
  const duplicate = await service.sendMessage(u1.id, u2.id, { body: 'hello bob', clientId: 'client-1' });
  assert.equal(duplicate.duplicate, true);
  assert.equal(duplicate.message.id, first.message.id);

  // unread is tracked per conversation for the recipient
  let conv = await service.listConversations(u2.id);
  let c1 = conv.conversations.find((c) => c.id === u1.id);
  assert.equal(c1.unread, 1);
  assert.equal(c1.last_message.body, 'hello bob');
  assert.equal(conv.unreadTotal, 1);

  // read state clears the unread count
  await service.markRead(u2.id, u1.id);
  conv = await service.listConversations(u2.id);
  assert.equal(conv.conversations.find((c) => c.id === u1.id).unread, 0);
  assert.equal(conv.unreadTotal, 0);

  // add 55 older messages then verify newest-50 pagination (no overlap)
  for (let i = 0; i < 55; i++) await service.sendMessage(i % 2 ? u2.id : u1.id, i % 2 ? u1.id : u2.id, { body: `msg ${i}` });
  const page1 = await service.getMessages(u2.id, u1.id, { limit: 50 });
  assert.equal(page1.messages.length, 50);
  assert.equal(page1.hasMore, true);
  assert.equal(page1.messages.at(-1).body, 'msg 54');
  const page2 = await service.getMessages(u2.id, u1.id, { limit: 50, beforeId: page1.messages[0].id });
  assert.ok(page2.messages.length > 0);
  const page1Ids = new Set(page1.messages.map((m) => m.id));
  assert.ok(page2.messages.every((m) => !page1Ids.has(m.id)), 'page 2 has no overlap');
  assert.ok(page2.messages.at(-1).id < page1.messages[0].id);

  // persistence: flush and reopen the database file
  init.saveDatabase();
  const path = process.env.DB_PATH;
  assert.ok(existsSync(path));
  const SQL = await initSqlJs();
  const fresh = new SQL.Database(readFileSync(path));
  const rows = fresh.exec('SELECT COUNT(*) FROM direct_messages')[0].values[0][0];
  assert.ok(rows >= 56, 'messages survive a server restart');
  fresh.close();
});

test('room invitation card carries room state and never a password', async () => {
  rooms.set('ROOM1', { id: 'ROOM1', host: u1.id, state: 'open', locked: true, players: 1, maxPlayers: 2, password: 'secret' });
  const res = await service.sendMessage(u1.id, u2.id, { body: '', invite: true });
  assert.equal(res.message.invite_room, 'ROOM1');
  assert.equal(res.message.invite_locked, true);
  assert.equal(res.message.invite.state, 'open');
  assert.ok(!JSON.stringify(res.message).includes('secret'), 'password is never exposed');
  rooms.set('ROOM1', { ...rooms.get('ROOM1'), state: 'full', players: 2 });
  const listed = await service.getMessages(u2.id, u1.id, { limit: 10 });
  assert.ok(listed.messages.some((m) => m.invite_room === 'ROOM1' && m.invite.state === 'full'));
  rooms.set('ROOM1', { ...rooms.get('ROOM1'), state: 'started' });
  await assert.rejects(() => service.sendMessage(u1.id, u2.id, { invite: true }), /already started/);
  rooms.delete('ROOM1');
  await assert.rejects(() => service.sendMessage(u1.id, u2.id, { invite: true }), /room first/);
});

test('reciprocal requests auto-accept', async () => {
  const a = await mkUser('dave');
  const b = await mkUser('erin');
  await service.sendFriendRequest(a.id, b.id);
  const res = await service.sendFriendRequest(b.id, a.id);
  assert.equal(res.status, 'friends');
  assert.equal(res.autoAccepted, true);
  assert.ok(service.isFriend(a.id, b.id));
});

test('decline, cancel, re-request and existing friendship', async () => {
  const a = await mkUser('frank');
  const b = await mkUser('grace');
  await service.sendFriendRequest(a.id, b.id);
  const declined = await service.declineFriendRequest(b.id, { userId: a.id });
  assert.equal(declined.status, 'declined');
  assert.ok(!service.isFriend(a.id, b.id));
  const again = await service.sendFriendRequest(a.id, b.id);
  assert.equal(again.status, 'outgoing');
  await service.cancelFriendRequest(a.id, b.id);
  const s = await service.getSocialState(b.id);
  assert.ok(!s.incoming.some((u) => u.id === a.id));
  await service.sendFriendRequest(a.id, b.id);
  await service.acceptFriendRequest(b.id, { userId: a.id });
  const existing = await service.sendFriendRequest(a.id, b.id);
  assert.equal(existing.status, 'friends');
  await service.removeFriend(a.id, b.id);
  assert.ok(!service.isFriend(a.id, b.id));
});

test('HTTP fallback routes share the same service', async () => {
  const ctx = { user: { id: u1.id, username: u1.username }, host: 'localhost', secure: false };
  const state = await callApi(ctx, 'GET /social/state', null);
  assert.equal(state.status, 200);
  assert.ok(state.data.friends.some((u) => u.id === u2.id));
  const search = await callApi(ctx, 'GET /social/players?q=' + encodeURIComponent(u2.username), null);
  assert.equal(search.status, 200);
  assert.ok(search.data.players.some((u) => u.id === u2.id));
  const messages = await callApi(ctx, `GET /social/messages/${u2.id}?limit=5`, null);
  assert.equal(messages.status, 200);
  assert.ok(Array.isArray(messages.data.messages));
});

test('legacy friends table migration is safe and idempotent', async () => {
  const db = init.getDbInstance();
  const a = await mkUser('legacyA');
  const b = await mkUser('legacyB');
  const c = await mkUser('legacyC');
  // simulate an old database: remove migration marker and write directional rows
  db.run("DELETE FROM schema_migrations WHERE name = 'social_v1'");
  db.run('INSERT OR IGNORE INTO friends (user_id, friend_id) VALUES (?, ?)', [a.id, b.id]);
  db.run('INSERT OR IGNORE INTO friends (user_id, friend_id) VALUES (?, ?)', [b.id, a.id]);
  db.run('INSERT OR IGNORE INTO friends (user_id, friend_id) VALUES (?, ?)', [a.id, c.id]);
  db.run('INSERT OR IGNORE INTO friends (user_id, friend_id) VALUES (?, ?)', [c.id, c.id]); // invalid self row
  ensureSocialSchema(db, () => {});
  assert.ok(service.isFriend(a.id, b.id), 'two opposite rows become one friendship');
  const row = db.exec(`SELECT COUNT(*) FROM friendships WHERE user_low = ${Math.min(a.id, b.id)} AND user_high = ${Math.max(a.id, b.id)}`)[0].values[0][0];
  assert.equal(row, 1, 'canonical single row');
  const cState = await service.getSocialState(c.id);
  assert.ok(cState.incoming.some((u) => u.id === a.id), 'single row becomes a pending request');
  assert.ok(!cState.incoming.some((u) => u.id === c.id), 'self relation is not migrated');
  ensureSocialSchema(db, () => {});
  const pending = db.exec("SELECT COUNT(*) FROM friend_requests WHERE sender_id = " + a.id + " AND recipient_id = " + c.id)[0].values[0][0];
  assert.equal(pending, 1, 'migration does not duplicate data');
});

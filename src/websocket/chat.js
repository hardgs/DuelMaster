// Chat, friends and room invites: small JSON text frames beside the binary game protocol
const worldLog = [];
const dmLog = new Map(); // "lowId:highId" -> messages
const pairKey = (a, b) => (a < b ? `${a}:${b}` : `${b}:${a}`);
const keep = (log, body) => { log.push(body); if (log.length > 50) log.shift(); };
const send = (sock, body) => { if (sock.readyState === 1) sock.send(JSON.stringify(body)); };
const socketsOf = (server, id) => [...server.clients].filter(([, c]) => c.userId === id).map(([sock]) => sock);
// friends = both players added each other; one row alone is a request
const isFriend = (db, a, b) => db((tx) => tx.get('SELECT COUNT(*) AS n FROM friends WHERE (user_id = ? AND friend_id = ?) OR (user_id = ? AND friend_id = ?)', [a, b, b, a]).n === 2);

async function friendsOf(server, db, me) {
  const rows = await db((tx) => tx.all(`SELECT u.id, u.username,
      EXISTS(SELECT 1 FROM friends WHERE user_id = ? AND friend_id = u.id) AS sent,
      EXISTS(SELECT 1 FROM friends WHERE user_id = u.id AND friend_id = ?) AS received
    FROM users u WHERE u.id IN (SELECT friend_id FROM friends WHERE user_id = ? UNION SELECT user_id FROM friends WHERE friend_id = ?)`, [me, me, me, me]));
  return {
    type: 'friends',
    friends: rows.filter((r) => r.sent && r.received).map((r) => ({ id: r.id, username: r.username, online: socketsOf(server, r.id).length > 0 })),
    requests: rows.filter((r) => r.received && !r.sent).map((r) => ({ id: r.id, username: r.username })),
  };
}

export async function handleChat(server, ws, data, db) {
  try {
    const client = server.clients.get(ws);
    if (!client || server.rateLimited(ws)) return;
    const msg = JSON.parse(String(data).slice(0, 1000));
    const me = client.userId;
    const other = Number(msg.id ?? msg.to ?? msg.with);

    if (msg.type === 'friends') return send(ws, await friendsOf(server, db, me));
    if (msg.type === 'friend-add' || msg.type === 'friend-remove') {
      if (!Number.isInteger(other) || other === me) return;
      const found = await db((tx) => {
        if (!tx.get('SELECT 1 AS x FROM users WHERE id = ?', [other])) return false;
        if (msg.type === 'friend-add') tx.run('INSERT OR IGNORE INTO friends (user_id, friend_id) VALUES (?, ?)', [me, other]);
        else tx.run('DELETE FROM friends WHERE (user_id = ? AND friend_id = ?) OR (user_id = ? AND friend_id = ?)', [me, other, other, me]);
        return true;
      });
      if (!found) return send(ws, { type: 'notice', text: `No player with ID ${other}` });
      send(ws, await friendsOf(server, db, me));
      if (msg.type === 'friend-add') send(ws, { type: 'notice', text: 'Done' });
      for (const sock of socketsOf(server, other)) {
        send(sock, await friendsOf(server, db, other));
        if (msg.type === 'friend-add') send(sock, { type: 'notice', text: `${client.username} added you as a friend` });
      }
      return;
    }
    if (msg.type === 'history') {
      if (!msg.with) return send(ws, { type: 'history', messages: worldLog });
      if (await isFriend(db, me, other)) send(ws, { type: 'history', with: other, messages: dmLog.get(pairKey(me, other)) || [] });
      return;
    }

    const now = Date.now();
    if (now - (ws.lastChat || 0) < 1000) return; // one message a second
    ws.lastChat = now;
    const room = client.roomId && server.rooms.get(client.roomId);
    const invite = msg.invite && room && !room.started ? room.id : undefined; // the server picks the room
    const text = invite ? 'invites you to a duel' : String(msg.text || '').trim().slice(0, 200);
    const channel = msg.channel === 'dm' ? 'dm' : msg.channel === 'duel' && !invite ? 'duel' : 'world';
    const duel = server.userDuel.get(me);
    if (!text || (channel === 'duel' && !duel)) return;
    if (channel === 'dm' && !(await isFriend(db, me, other))) return send(ws, { type: 'notice', text: 'You can message friends only' });
    const body = { type: 'chat', channel, from: client.username, fromId: me, to: channel === 'dm' ? other : undefined, text, invite, locked: invite ? !!room.password : undefined, at: now };
    if (channel === 'world') keep(worldLog, body);
    if (channel === 'dm') {
      const key = pairKey(me, other);
      if (!dmLog.has(key)) dmLog.set(key, []);
      keep(dmLog.get(key), body);
    }
    const readers = { world: () => true, duel: (id) => id === duel.player1Id || id === duel.player2Id, dm: (id) => id === me || id === other }[channel];
    for (const [sock, c] of server.clients) if (readers(c.userId)) send(sock, body);
  } catch (e) {
    console.error('chat:', e.message);
  }
}

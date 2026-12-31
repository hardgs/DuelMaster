// End-to-end social checks over the real server: friend request, multi-socket presence,
// real-time direct messages, RPC fallback and room invite cards.   PORT=3000 node tests/e2e-social.mjs
import WebSocket from 'ws';
import { loadProtobuf, Messages, decodeServerMessage, MessageType } from '../src/websocket/protobuf.js';
await loadProtobuf();
const PORT = process.env.PORT || 3000;
const base = `http://localhost:${PORT}`;
const sleep = (ms) => new Promise((r) => setTimeout(r, ms));
let failures = 0;
const check = (ok, label) => { console.log(`${ok ? 'ok  ' : 'FAIL'} ${label}`); if (!ok) failures++; };
const api = async (path, opts = {}, cookie = '') => {
  const r = await fetch(base + path, { ...opts, headers: { 'Content-Type': 'application/json', cookie, ...(opts.headers || {}) } });
  return { r, j: await r.json().catch(() => null) };
};
const cookiesOf = (r) => r.headers.getSetCookie().map((c) => c.split(';')[0]).join('; ');

const ga = await api('/api/auth/guest', { method: 'POST' });
const gb = await api('/api/auth/guest', { method: 'POST' });
const A = { id: ga.j.user.id, name: ga.j.user.username, cookie: cookiesOf(ga.r) };
const B = { id: gb.j.user.id, name: gb.j.user.username, cookie: cookiesOf(gb.r) };
check(!!A.id && !!B.id && A.id !== B.id, `two guests created (${A.name}, ${B.name})`);

const req = await api('/api/social/requests', { method: 'POST', body: JSON.stringify({ user_id: B.id }) }, A.cookie);
check(req.j?.status === 'outgoing', 'A sends friend request to B');
const acc = await api('/api/social/requests/accept', { method: 'POST', body: JSON.stringify({ user_id: A.id }) }, B.cookie);
check(acc.j?.status === 'friends', 'B accepts friend request');

function connect(user) {
  const ws = new WebSocket(`ws://localhost:${PORT}/ws`, { headers: { cookie: user.cookie } });
  const texts = [];
  const binary = [];
  const waiters = [];
  ws.on('message', (data, isBinary) => {
    if (!isBinary) { const m = JSON.parse(data.toString()); texts.push(m); waiters.forEach((w) => w()); return; }
    const m = decodeServerMessage(new Uint8Array(data)); binary.push(m); waiters.forEach((w) => w());
  });
  const wait = (pred, label, ms = 3000) => new Promise((resolve, reject) => {
    const hit = () => { const idx = texts.findIndex(pred); return idx >= 0 ? texts[idx] : binary.find(pred); };
    const first = hit(); if (first) return resolve(first);
    const t = setTimeout(() => { reject(new Error('timeout: ' + label)); }, ms);
    const checkAgain = () => { const m = hit(); if (m) { clearTimeout(t); resolve(m); return true; } return false; };
    waiters.push(checkAgain);
  });
  const rpc = (route, body = null) => new Promise((resolve) => {
    const id = Math.floor(Math.random() * 1e9);
    const timer = setTimeout(() => resolve(null), 3000);
    const off = () => {
      const m = binary.find((x) => x.rpc && x.rpc.id === id);
      if (m) { clearTimeout(timer); clearInterval(iv); resolve({ status: m.rpc.status, data: JSON.parse(m.rpc.data) }); return true; }
      return false;
    };
    const iv = setInterval(off, 30);
    ws.send(Messages.rpc(id, route, body));
  });
  return { ws, texts, binary, wait, rpc };
}

const wsA = connect(A);
const authA = await wsA.wait((m) => m.type === MessageType.AUTH_RESPONSE, 'A auth');
check(authA?.auth?.success === true, 'A socket authenticates with cookie');
const wsB1 = connect(B);
const authB = await wsB1.wait((m) => m.type === MessageType.AUTH_RESPONSE, 'B auth');
check(authB?.auth?.success === true, 'B socket 1 authenticates with cookie');
const pOnline = await wsA.wait((m) => m.type === 'presence' && m.userId === B.id && m.online === true, 'presence online');
check(!!pOnline, 'A gets presence: B is online when first socket opens');
await sleep(150);

// second socket = second tab/device; no presence churn while one socket stays open
const wsB2 = connect(B);
await wsB2.wait((m) => m.type === MessageType.AUTH_RESPONSE, 'B auth 2');
let pOff = wsA.texts.filter((m) => m.type === 'presence' && m.userId === B.id && m.online === false).length;
check(pOff === 0, 'second socket does not mark B offline');
wsB1.ws.close();
await sleep(350);
pOff = wsA.texts.filter((m) => m.type === 'presence' && m.userId === B.id && m.online === false).length;
check(pOff === 0, 'closing one of two sockets keeps B online');
wsB2.ws.close();
const offMsg = await wsA.wait((m) => m.type === 'presence' && m.userId === B.id && m.online === false, 'presence offline');
check(!!offMsg, 'closing the last socket marks B offline');
await sleep(250);

// reconnect B and test real-time DMs both ways + RPC
const wsB = connect(B);
await wsB.wait((m) => m.type === MessageType.AUTH_RESPONSE, 'B auth 3');
await wsA.wait((m) => m.type === 'presence' && m.userId === B.id && m.online === true, 'presence online 2');
const send1 = await api('/api/social/messages', { method: 'POST', body: JSON.stringify({ to: B.id, body: 'hello from A', client_id: 'e2e-a1' }) }, A.cookie);
check(send1.j?.success === true, 'A sends DM over HTTP');
const dmB = await wsB.wait((m) => m.type === 'direct_message' && m.message?.client_id === 'e2e-a1', 'B receives DM');
check(dmB?.message?.body === 'hello from A' && dmB.message.sender_id === A.id, 'B receives direct_message in real time');
check(!JSON.stringify(dmB.message).includes('password'), 'message payload carries no password field');

const rpcSend = await wsB.rpc('POST /social/messages', { to: A.id, body: 'hi from B over ws', client_id: 'e2e-b1' });
check(rpcSend?.status === 200 && rpcSend.data?.success === true, 'B sends DM over WS RPC');
const dmA = await wsA.wait((m) => m.type === 'direct_message' && m.message?.client_id === 'e2e-b1', 'A receives DM');
check(dmA?.message?.body === 'hi from B over ws', 'A receives B reply in real time');

const rpcState = await wsA.rpc('GET /social/state');
check(rpcState?.status === 200 && rpcState.data?.friends?.some((u) => u.id === B.id && u.online === true), 'WS RPC GET /social/state returns friend with online flag');

const msgs = await api(`/api/social/messages/${B.id}?limit=50`, {}, A.cookie);
check(msgs.j?.messages?.some((m) => m.body === 'hello from A') && msgs.j.messages.some((m) => m.body === 'hi from B over ws'), 'messages persist and load over HTTP');
const conv = await api('/api/social/conversations', {}, B.cookie);
check(conv.j?.conversations?.find((c) => c.id === A.id)?.unread >= 1, 'B conversation shows unread for the new message');

// room invite card: create a room on the socket, send the invite, then leave cleanly
wsA.ws.send(Messages.createRoom(false, '', 2));
const created = await wsA.wait((m) => m.createRoom && m.createRoom.roomId, 'create room');
const roomId = created.createRoom.roomId;
await sleep(1100); // the send rate limit is 1 message per second
const inv = await api('/api/social/messages', { method: 'POST', body: JSON.stringify({ to: B.id, invite: true }) }, A.cookie);
check(inv.j?.success === true && inv.j.message?.invite_room === roomId, `A sends a room invite to B (${inv.j?.success ? 'ok' : inv.r.status + ' ' + inv.j?.error})`);
if (inv.j?.success) {
  const invCard = await wsB.wait((m) => m.type === 'direct_message' && m.message?.invite_room === roomId, 'B receives invite card');
  check(invCard?.message?.invite?.state === 'open' && invCard.message.invite.locked === false, 'invite card carries open room state without a password');
  check(!JSON.stringify(invCard.message).includes('password'), 'invite payload has no password');
}
wsA.ws.send(Messages.leaveRoom());

for (const c of [wsA, wsB]) c.ws.close();
await sleep(300);
console.log(failures ? `\n${failures} social e2e check(s) failed` : '\nAll social e2e checks passed');
process.exit(failures ? 1 : 0);

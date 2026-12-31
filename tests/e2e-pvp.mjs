import WebSocket from 'ws';
import { loadProtobuf, Messages, decodeServerMessage, MessageType, ActionType } from '../src/websocket/protobuf.js';
await loadProtobuf();
const PORT = process.env.PORT || 3000, base = `http://localhost:${PORT}`;
const guest = async () => { const r = await fetch(base + '/api/auth/guest', { method: 'POST' }); return r.headers.getSetCookie().map(c => c.split(';')[0]).join('; '); };
async function connect(cookie) {
  const ws = new WebSocket(`ws://localhost:${PORT}/ws`, { headers: { cookie } }); const inbox = [];
  ws.on('message', (d, isBinary) => { if (isBinary) inbox.push(decodeServerMessage(new Uint8Array(d))); });
  await new Promise(r => ws.on('open', r));
  const wait = async (pred, ms = 4000) => { const t = Date.now(); while (Date.now() - t < ms) { const h = inbox.find(pred); if (h) return h; await new Promise(r => setTimeout(r, 25)); } throw new Error('timeout'); };
  await wait(m => m.auth?.success);
  return { ws, inbox, wait };
}
const A = await connect(await guest()), B = await connect(await guest());
A.ws.send(Messages.joinLobby()); B.ws.send(Messages.joinLobby());
A.ws.send(Messages.createRoom(false, '', 2));
const created = await A.wait(m => m.createRoom?.success); console.log('room', created.createRoom.roomId);
const lob = await B.wait(m => (m.lobbyUpdate?.openRooms?.length || m.joinLobby?.state?.openRooms?.length)); console.log('B sees rooms', (lob.lobbyUpdate?.openRooms || lob.joinLobby.state.openRooms).length);
B.ws.send(Messages.joinRoom(created.createRoom.roomId, ''));
const sa = await A.wait(m => m.duelStart), sb = await B.wait(m => m.duelStart);
console.log('duel started: A turn?', sa.duelStart.currentTurn === sa.duelStart.player.userId, 'B hand', sb.duelStart.player.hand.length, 'B sees A hand hidden', sb.duelStart.opponent.hand.every(c => c.name === '???'));
B.ws.send(Messages.playerAction({ type: ActionType.END_PHASE, endPhase: {} }));
await B.wait(m => m.error); console.log('B out-of-turn rejected');
A.ws.send(Messages.surrender());
const e = await B.wait(m => m.duelEnd); console.log('B sees end, winner is B?', e.duelEnd.winnerId === e.duelEnd.player.userId);
process.exit(0);

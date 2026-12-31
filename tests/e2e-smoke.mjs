import WebSocket from 'ws';
import { loadProtobuf, Messages, decodeServerMessage, MessageType, ActionType } from '../src/websocket/protobuf.js';
await loadProtobuf();
const PORT=process.env.PORT||3000; const base='http://localhost:'+PORT;
async function api(path, opts={}, cookie=''){ const r=await fetch(base+path,{...opts,headers:{'Content-Type':'application/json',cookie,...(opts.headers||{})}}); return {r, j: await r.json().catch(()=>null)}; }
const ck = r => r.headers.getSetCookie().map(c=>c.split(';')[0]).join('; ');

let g = await api('/api/auth/guest',{method:'POST'});
console.log('guest', g.r.status, g.j.user?.username, 'tokensInBody:', 'accessToken' in g.j);
const cookie = ck(g.r);
console.log('REST api closed:', (await api('/api/decks',{},cookie)).r.status);

const ws = new WebSocket('ws://localhost:'+PORT+'/ws',{headers:{cookie}});
const inbox=[]; let waiters=[]; let rid=0; const pend=new Map();
ws.on('message',(d,isBinary)=>{ if(!isBinary) return; // text frames are social JSON events
 const m=decodeServerMessage(new Uint8Array(d)); if(m.rpc){ const p=pend.get(m.rpc.id); if(p){pend.delete(m.rpc.id); p({status:m.rpc.status,data:JSON.parse(m.rpc.data)});} return;} inbox.push(m); waiters=waiters.filter(w=>!w(m)); });
const waitFor=(pred,ms=4000)=>new Promise((res,rej)=>{ const hit=inbox.find(pred); if(hit) return res(hit); const t=setTimeout(()=>rej(new Error('timeout')),ms); waiters.push(m=>{ if(pred(m)){clearTimeout(t);res(m);return true} return false}); });
const rpc=(route,body)=>new Promise(res=>{ const id=++rid; pend.set(id,res); ws.send(Messages.rpc(id,route,body)); });
await new Promise(r=>ws.on('open',r));
const a = await waitFor(m=>m.type===MessageType.AUTH_RESPONSE && m.auth);
console.log('ws auth', a.auth.success, a.auth.user?.username);

console.log('me', (await api('/api/auth/me',{},cookie)).j.user.stats);
console.log('decks', (await rpc('GET /decks')).data.decks.map(d=>[d.name,d.main_count,d.is_active]));
const shop=(await rpc('GET /shop')).data; console.log('shop items', shop.items.map(i=>i.name), 'coins', shop.coins);
let buy=await rpc('POST /shop/buy',{item_id:1,quantity:-5}); console.log('neg qty', buy.status, buy.data.error);
buy=await rpc('POST /shop/buy',{item_id:1,quantity:2}); console.log('buy', buy.status, buy.data.coins, buy.data.received_cards?.length);
let s=await rpc('GET /cards/search?type=Monster&limit=3'); console.log('search monster', s.data.total, s.data.cards.length);
console.log('bad route', (await rpc('GET /../../etc/passwd')).status, 'unknown', (await rpc('GET /nope')).status);
console.log('badlogin', (await api('/api/auth/login',{method:'POST',body:JSON.stringify({username:{a:1},password:'x'})})).r.status);

ws.send(Messages.joinLobby());
const lob = await waitFor(m=>m.joinLobby && m.joinLobby.state); console.log('lobby ok coins', lob.joinLobby.state.yourCoins);
const deckId=(await rpc('GET /decks')).data.decks[0].id;
ws.send(Messages.startAIDuel(deckId,1));
const st = await waitFor(m=>m.startAiDuel).catch(e=>{console.log('INBOX',inbox.map(m=>[m.type,Object.keys(m.toJSON?m.toJSON():m)].join(':')));process.exit(1)}); console.log('ai duel', st.startAiDuel.success, st.startAiDuel.error);
const state = st.startAiDuel.initialState;
console.log('hand', state.player.hand.length, state.player.hand[0]?.name, 'instance', state.player.hand[0]?.instanceId, 'turn', state.currentTurn, 'phase', state.currentPhase, 'LP', state.player.lifePoints, 'mz', state.player.field.monsterZones.length);
// try summon first monster
const mon = state.player.hand.find(c=>c.isMonster && c.level<=4);
if(mon){ ws.send(Messages.playerAction({type:ActionType.SUMMON, summon:{cardInstanceId:mon.instanceId, zoneIndex:0}})); }
await new Promise(r=>setTimeout(r,1500));
const ups = inbox.filter(m=>m.duelUpdate); const errs=inbox.filter(m=>m.error);
console.log('updates', ups.length, 'errors', errs.map(e=>e.error.message));
const last=ups.at(-1)?.duelUpdate; if(last){ console.log('after: phase', last.state.currentPhase,'mz0', last.state.player.field.monsterZones[0]?.name, 'lastAction', last.lastAction?.action); }
// end phase several times then surrender
for(let i=0;i<4;i++){ ws.send(Messages.playerAction({type:ActionType.END_PHASE,endPhase:{}})); await new Promise(r=>setTimeout(r,150)); }
await new Promise(r=>setTimeout(r,6000));
const lastU=inbox.filter(m=>m.duelUpdate).at(-1).duelUpdate.state; console.log('ERRS', inbox.filter(m=>m.error).map(e=>e.error.message)); console.log('AI side: monsters', lastU.opponent.field.monsterZones.filter(z=>z.instanceId).length, 'hand', lastU.opponent.hand.length, 'log', lastU.actionLog.slice(-3).map(a=>a.playerName+':'+a.action));
console.log('state after endphase: turn', inbox.filter(m=>m.duelUpdate).at(-1)?.duelUpdate.state.currentTurn, 'turnCount', inbox.filter(m=>m.duelUpdate).at(-1)?.duelUpdate.state.turnCount);
ws.send(Messages.surrender());
const end = await waitFor(m=>m.duelEnd).catch(e=>null); console.log('duel end', !!end, end?.duelEnd.winnerId, end?.duelEnd.ended);
const me2=(await api('/api/auth/me',{},cookie)).j.user; console.log('stats after', me2.stats, 'titles', me2.titles.map(t=>t.name));
console.log('history', JSON.stringify((await rpc('GET /history')).data.duels.map(d=>[d.winner_is_ai,d.winner_id,d.turns])));
ws.close(); setTimeout(()=>process.exit(0),200);

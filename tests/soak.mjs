// Soak test: random legal-ish play against the AI with random pool decks. Catches crashes, hangs and stuck chains in card scripts.
//   node tests/soak.mjs [games=200]
import { mkdtempSync } from 'fs';
import { tmpdir } from 'os';
import { join } from 'path';
process.env.DB_PATH = join(mkdtempSync(join(tmpdir(), 'dm-soak-')), 's.db');
const { boot } = await import('../src/game/scripting/testkit.js');
const { DuelEngine } = await import('../src/game/duel.js');
const { ActionType } = await import('../src/websocket/protobuf.js');

const db = await boot();
const rows = db.exec('SELECT id, is_monster FROM cards')[0].values.map(([id, m]) => ({ id, m }));
const rnd = (n) => Math.floor(Math.random() * n);
const pick = (a) => a[rnd(a.length)];
const games = Number(process.argv[2] || 200);
const fails = []; let finished = 0; let stalled = 0; let totalActions = 0; const used = new Map();

function randomDeck() {
  const cards = [];
  while (cards.length < 40) { const c = pick(rows); if (cards.filter((x) => x === c.id).length < 3) cards.push(c.id); }
  const counts = {}; for (const c of cards) counts[c] = (counts[c] || 0) + 1;
  return { id: 1, name: 'soak', cards_json: JSON.stringify(Object.entries(counts).map(([id, count]) => ({ card_id: Number(id), count, deck_section: 'main' }))) };
}

for (let g = 0; g < games; g++) {
  const duel = new DuelEngine('soak' + g, { userId: 1, username: 'Bot' }, null, randomDeck(), true, 'normal', db);
  const me = duel.player1;
  let steps = 0;
  try {
    while (!duel.ended && steps++ < 600) {
      if (duel.currentTurn === 'ai') {
        const a = duel.getAIAction() || { type: ActionType.END_PHASE };
        const r = await duel.processAction('ai', a);
        if (!r.success) await duel.processAction('ai', { type: ActionType.END_PHASE });
        continue;
      }
      const options = [{ type: ActionType.END_PHASE }];
      for (const c of me.hand) {
        options.push({ type: ActionType.SUMMON, cardInstanceId: c.instanceId, zoneIndex: rnd(5), tributeIds: me.field.monsterZones.filter(Boolean).slice(0, 2).map((m) => m.instanceId) });
        options.push({ type: ActionType.SET, cardInstanceId: c.instanceId, zoneIndex: rnd(5) });
        options.push({ type: ActionType.ACTIVATE, cardInstanceId: c.instanceId });
      }
      for (const m of me.field.monsterZones.filter(Boolean)) {
        const t = pick([null, ...duel.player2.field.monsterZones.filter(Boolean)]);
        options.push({ type: ActionType.ATTACK, attackerId: m.instanceId, targetId: t ? t.instanceId : 0 });
        options.push({ type: ActionType.ACTIVATE, cardInstanceId: m.instanceId });
        options.push({ type: ActionType.FLIP_SUMMON, cardInstanceId: m.instanceId });
        options.push({ type: ActionType.CHANGE_POSITION, cardInstanceId: m.instanceId, toDefense: !!rnd(2) });
      }
      for (const s of me.field.spellTrapZones.filter(Boolean)) options.push({ type: ActionType.ACTIVATE, cardInstanceId: s.instanceId });
      const action = rnd(4) === 0 ? { type: ActionType.END_PHASE } : pick(options);
      const card = duel.findCardAnywhere(me, action.cardInstanceId);
      const r = await duel.processAction(1, action);
      totalActions++;
      if (r.success && card && action.type === ActionType.ACTIVATE) used.set(card.name, (used.get(card.name) || 0) + 1);
    }
    if (duel.ended) finished++;
    if (!duel.ended) { stalled++; if (duel.busy || duel.script.chain.length) fails.push(`game ${g}: stuck mid-resolution (busy ${duel.busy}, chain ${duel.script.chain.length})`); }
    if (duel.script.chain.length) fails.push(`game ${g}: chain left open`);
  } catch (err) {
    fails.push(`game ${g}: ${err.stack.split('\n').slice(0, 4).join(' | ')}`);
  }
}
console.log(`${games} games, ${finished} finished, ${stalled} stalemates (random play), ${totalActions} human actions`);
console.log(`effects resolved by name (top): ${[...used.entries()].sort((a, b) => b[1] - a[1]).slice(0, 12).map(([n, c]) => `${n}×${c}`).join(', ')}`);
console.log(`distinct cards whose effect ran: ${used.size}`);
if (fails.length) { console.error(`${fails.length} problems:`); fails.slice(0, 10).forEach((f) => console.error('  ' + f)); process.exit(1); }
console.log('soak OK');

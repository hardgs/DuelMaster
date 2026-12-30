// Compiles the printed text of every pool card into effect IR (src/game/scripts/effects.json) and the
// UI manifest (public/card-scripts.json). Cards with a hand-written Lua script keep that script; the
// runtime (src/game/scripting/ir.js) only uses the IR for cards without one.
//
//   node scripts/compile-effects.mjs              # write both files + print the coverage report
//   node scripts/compile-effects.mjs --report     # coverage report only
//   node scripts/compile-effects.mjs --card 55144522[,...]   # print the IR of given cards
//   node scripts/compile-effects.mjs --misses 60  # list the most frequent unparsed sentences
import { readFileSync, writeFileSync, existsSync, readdirSync } from 'fs';
import { resolve } from 'path';
import { PROJECT_ROOT } from '../src/config.js';
import { compileCard, cleanEffect } from './effect-compiler/compile.mjs';
import { splitClauses, splitSections } from './effect-compiler/text.mjs';

const args = process.argv.slice(2);
const flag = (name) => { const i = args.indexOf(name); return i >= 0 ? args[i + 1] : null; };
const data = JSON.parse(readFileSync(resolve(PROJECT_ROOT, 'src/game/card-data.json'), 'utf8')).data;
const LUA_DIR = resolve(PROJECT_ROOT, 'lua/cards');
const luaIds = new Set(existsSync(LUA_DIR) ? readdirSync(LUA_DIR).filter((f) => f.endsWith('.lua')).map((f) => parseInt(f, 10)) : []);

if (flag('--card')) {
  for (const id of flag('--card').split(',').map(Number)) {
    const card = data.find((c) => c.id === id);
    if (!card) { console.log(`${id}: not in the pool`); continue; }
    const ir = compileCard(card);
    console.log(`\n=== ${card.id} ${card.name} [${card.humanReadableCardType}]${luaIds.has(card.id) ? ' (hand-written Lua wins)' : ''}`);
    console.log(card.desc);
    for (const e of ir.effects) console.log('  ', JSON.stringify(cleanEffect(e)));
    for (const u of ir.unparsed) console.log('   ?', u);
  }
  process.exit(0);
}

const out = {};
const stats = { cards: 0, vanilla: 0, withText: 0, covered: 0, full: 0, lua: 0, clauses: 0, parsed: 0 };
const misses = new Map();
const kindCount = {};
const byFrame = {};
for (const card of data) {
  stats.cards++;
  const flavor = card.frameType === 'normal' || card.frameType === 'normal_pendulum';
  if (flavor || !card.desc) { stats.vanilla++; continue; }
  stats.withText++;
  if (luaIds.has(card.id)) stats.lua++;
  const ir = compileCard(card);
  const effects = ir.effects.map(cleanEffect);
  const totalClauses = splitClauses(card.desc).length;
  stats.clauses += totalClauses;
  stats.parsed += totalClauses - ir.unparsed.length;
  for (const u of ir.unparsed) misses.set(u.replace(/\d+/g, 'N').toLowerCase(), (misses.get(u.replace(/\d+/g, 'N').toLowerCase()) || 0) + 1);
  if (effects.length) stats.covered++;
  if (effects.length && !ir.unparsed.length) stats.full++;
  for (const e of effects) kindCount[e.kind] = (kindCount[e.kind] || 0) + 1;
  const fr = (byFrame[card.frameType] ||= { n: 0, covered: 0 });
  fr.n++; if (effects.length) fr.covered++;
  if (effects.length) out[card.id] = { name: card.name, effects };
}

if (!args.includes('--report')) {
  writeFileSync(resolve(PROJECT_ROOT, 'src/game/scripts/effects.json'), JSON.stringify({ v: 1, cards: out }));
  // UI manifest: { id: { name, effects: [{kind, description}] } } - merged with the Lua manifest by build-cards.js
  const manifest = Object.fromEntries(Object.entries(out).map(([id, c]) => [id, { name: c.name, effects: c.effects.map((e) => ({ kind: e.kind, description: e.desc || '' })) }]));
  writeFileSync(resolve(PROJECT_ROOT, 'public/card-effects.json'), JSON.stringify(manifest));
  console.log(`wrote ${Object.keys(out).length} cards to src/game/scripts/effects.json`);
}

const pct = (a, b) => (b ? ((100 * a) / b).toFixed(1) + '%' : '-');
console.log(`\nEffect compiler coverage`);
console.log(`  cards: ${stats.cards} (vanilla ${stats.vanilla}, with effect/spell/trap text ${stats.withText}, hand-written Lua ${stats.lua})`);
console.log(`  cards with at least one compiled effect: ${stats.covered} = ${pct(stats.covered, stats.withText)} of text cards`);
console.log(`  cards with EVERY sentence compiled:     ${stats.full} = ${pct(stats.full, stats.withText)}`);
console.log(`  sentences compiled: ${stats.parsed}/${stats.clauses} = ${pct(stats.parsed, stats.clauses)}`);
console.log(`  effect kinds: ${Object.entries(kindCount).sort((a, b) => b[1] - a[1]).map(([k, v]) => `${k} ${v}`).join(', ')}`);
console.log('  by frame type: ' + Object.entries(byFrame).sort((a, b) => b[1].n - a[1].n).map(([k, v]) => `${k} ${pct(v.covered, v.n)}`).join(', '));
if (flag('--misses')) {
  console.log(`\nmost frequent unparsed sentences:`);
  for (const [s, n] of [...misses].sort((a, b) => b[1] - a[1]).slice(0, Number(flag('--misses')))) console.log(String(n).padStart(5), s.slice(0, 140));
}

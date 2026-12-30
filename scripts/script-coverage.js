// Which cards of the pool have logic?   npm run script:coverage
// A card counts as scripted when it has a hand-written Lua script (lua/cards/<id>.lua) or a
// text-compiled effect (src/game/scripts/effects.json, built by `npm run effects:compile`).
import { readFileSync, existsSync } from 'fs';
import { resolve } from 'path';
import { PROJECT_ROOT } from '../src/config.js';

const cards = JSON.parse(readFileSync(resolve(PROJECT_ROOT, 'src/game/card-data.json'), 'utf8')).data;
const irFile = resolve(PROJECT_ROOT, 'src/game/scripts/effects.json');
const ir = existsSync(irFile) ? JSON.parse(readFileSync(irFile, 'utf8')).cards : {};
const lua = (id) => existsSync(resolve(PROJECT_ROOT, `lua/cards/${id}.lua`));
const compiled = (id) => !!ir[id]?.effects?.length;
// Normal Monsters have no effect. Everything else (effect monsters, every Spell and Trap) needs logic.
const needs = (c) => c.frameType !== 'normal' && c.frameType !== 'normal_pendulum';

const vanilla = cards.filter((c) => !needs(c));
const need = cards.filter(needs);
const hand = need.filter((c) => lua(c.id));
const text = need.filter((c) => !lua(c.id) && compiled(c.id));
const missing = need.filter((c) => !lua(c.id) && !compiled(c.id));
const pct = (a, b) => (b ? ((100 * a) / b).toFixed(1) : '0.0');
console.log(`Pool: ${cards.length} cards | vanilla (no logic needed): ${vanilla.length} | cards with logic: ${hand.length + text.length}/${need.length} (${pct(hand.length + text.length, need.length)}%)`);
console.log(`  hand-written Lua: ${hand.length} | text-compiled effects: ${text.length}`);
if (!existsSync(irFile)) console.log('  (no effect IR found - run `npm run effects:compile`)');
if (missing.length > 25) {
  console.log(`\n${missing.length} cards keep only their printed text (sentences the compiler does not understand yet). First 25:`);
  for (const c of missing.slice(0, 25)) console.log(`  ${c.id}  ${c.name}  (${c.humanReadableCardType})`);
  console.log('  npm run effects:report lists the most frequent unparsed sentences.');
} else if (missing.length) {
  console.log('\nMissing logic:');
  for (const c of missing) console.log(`  ${c.id}  ${c.name}  (${c.humanReadableCardType})`);
  process.exit(1);
} else console.log('Every effect card has logic.');

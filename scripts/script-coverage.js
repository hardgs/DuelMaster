// Which cards of the pool have logic?   npm run script:coverage
// Every card with logic has a Lua script: lua/cards/<id>.lua (compiled to JS by scripts/build-cards.js).
import { readFileSync, existsSync } from 'fs';
import { resolve } from 'path';
import { PROJECT_ROOT } from '../src/config.js';

const cards = JSON.parse(readFileSync(resolve(PROJECT_ROOT, 'src/game/card-data.json'), 'utf8')).data;
const lua = (id) => existsSync(resolve(PROJECT_ROOT, `lua/cards/${id}.lua`));
// Normal Monsters have no effect. Everything else (effect monsters, every Spell and Trap) needs logic.
const needs = (c) => c.frameType !== 'normal' && c.frameType !== 'normal_pendulum';

const vanilla = cards.filter((c) => !needs(c));
const need = cards.filter(needs);
const scripted = need.filter((c) => lua(c.id));
const missing = need.filter((c) => !lua(c.id));
const pct = (a, b) => (b ? ((100 * a) / b).toFixed(1) : '0.0');
console.log(`Pool: ${cards.length} cards | vanilla (no logic needed): ${vanilla.length} | cards with a Lua script: ${scripted.length}/${need.length} (${pct(scripted.length, need.length)}%)`);
if (missing.length > 25) {
  console.log(`\n${missing.length} cards have no script yet. First 25:`);
  for (const c of missing.slice(0, 25)) console.log(`  ${c.id}  ${c.name}  (${c.humanReadableCardType})`);
} else if (missing.length) {
  console.log('\nMissing scripts:');
  for (const c of missing) console.log(`  ${c.id}  ${c.name}  (${c.humanReadableCardType})`);
} else console.log('Every effect card has a Lua script.');

// Expands src/game/card-pool.json to EVERY real card in cardsinfo.json (14,000+ cards).
// Excludes Skill cards, Tokens and "???" placeholder cards, which are not playable.
// The 500 cards of the previous pool stay first (same order); every other card follows sorted by name.
// Run: node scripts/expand-pool-all.js   (then `npm run pool:extract` regenerates card-data.json)
import { readFileSync, writeFileSync } from 'fs';
import { resolve } from 'path';
import { PROJECT_ROOT } from '../src/config.js';

const POOL_FILE = resolve(PROJECT_ROOT, 'src/game/card-pool.json');
const INFO_FILE = resolve(PROJECT_ROOT, 'cardsinfo.json');

const kindOf = (c) => {
  if (c.type === 'Spell Card') return 'spell';
  if (c.type === 'Trap Card') return 'trap';
  if (c.type?.includes('Monster')) return 'monster';
  return null;
};

const pool = JSON.parse(readFileSync(POOL_FILE, 'utf8'));
const existing = new Map((pool.cards || []).map((c) => [c.id, c]));
const all = JSON.parse(readFileSync(INFO_FILE, 'utf8')).data;

const playable = all.filter((c) => {
  if (c.frameType === 'skill' || c.frameType === 'token') return false; // not real cards
  if (!c.name || c.name === '???') return false; // tournament deck-list placeholder
  if (!kindOf(c)) return false;
  if (!c.desc && c.frameType !== 'normal') return false;
  return true;
});

const kept = [...existing.values()].filter((c) => playable.some((p) => p.id === c.id));
const added = playable
  .filter((c) => !existing.has(c.id))
  .sort((a, b) => a.name.localeCompare(b.name) || a.id - b.id)
  .map((c) => ({ id: c.id, name: c.name, kind: kindOf(c) }));

const cards = [...kept, ...added];
const byId = new Map(all.map((c) => [c.id, c]));
// the pool must agree with the database on names (extract-pool.js warns otherwise)
for (const c of cards) { const d = byId.get(c.id); if (d && d.name !== c.name) c.name = d.name; }

const kinds = { monster: 0, spell: 0, trap: 0 };
for (const c of cards) kinds[c.kind]++;

const out = {
  comment: `Playable pool: ${cards.length} cards = every real card in cardsinfo.json (Skills, Tokens and "???" placeholders excluded). Scripts: lua/cards/<id>.lua (hand-written) win over the text-compiled effects in src/game/scripts/effects.json (npm run effects:compile). Regenerate details with: npm run pool:extract`,
  cards,
};
writeFileSync(POOL_FILE, JSON.stringify(out) + '\n');
console.log(`Pool: ${cards.length} cards (${kept.length} kept from the previous pool, ${added.length} added)`);
console.log('By kind:', JSON.stringify(kinds));
if (kept.length !== existing.size) console.log(`note: ${existing.size - kept.length} previous pool cards are not playable and were dropped`);

// Expands src/game/card-pool.json from 400 to 500 cards (adds 100 curated cards from cardsinfo.json).
// Keeps every existing pool card untouched. Adds 100 new unique cards.
// Run: node scripts/expand-pool-500.js   (then `npm run pool:extract` regenerates card-data.json)
import { readFileSync, writeFileSync } from 'fs';
import { resolve } from 'path';
import { PROJECT_ROOT } from '../src/config.js';

const POOL_FILE = resolve(PROJECT_ROOT, 'src/game/card-pool.json');
const INFO_FILE = resolve(PROJECT_ROOT, 'cardsinfo.json');

const ADD = 100;
// frameType -> how many NEW cards of that kind to add (effect-heavy mix)
const QUOTAS = {
  effect: 40,
  spell: 25,
  trap: 20,
  xyz: 5,
  link: 4,
  synchro: 3,
  fusion: 2,
  ritual: 1,
};
const MAX_PER_ARCHETYPE = 4;
const MAX_PER_RACE = 10;
const MAX_PER_ATTRIBUTE = 24;

const pool = JSON.parse(readFileSync(POOL_FILE, 'utf8'));
const existing = new Map(pool.cards.map((c) => [c.id, c]));
const all = JSON.parse(readFileSync(INFO_FILE, 'utf8')).data;

const kindOf = (c) => {
  if (c.type === 'Spell Card') return 'spell';
  if (c.type === 'Trap Card') return 'trap';
  if (c.type?.includes('Monster')) return 'monster';
  return null;
};
const frameGroup = (c) => {
  const ft = c.frameType || '';
  if (ft === 'spell' || ft === 'trap') return ft;
  if (ft.endsWith('_pendulum')) return ft.replace('_pendulum', '');
  return ft; // normal | effect | ritual | fusion | synchro | xyz | link
};

const usable = all.filter((c) => {
  if (c.name === '???') return false;
  if (!['spell', 'trap', 'effect', 'ritual', 'fusion', 'synchro', 'xyz', 'link'].includes(frameGroup(c))) return false; // normal monsters are already plenty
  if (!c.card_images?.length || !c.desc) return false;
  if (kindOf(c) === null) return false;
  if (kindOf(c) === 'monster' && c.atk != null && (c.atk < 0 || c.atk > 5000)) return false;
  if (kindOf(c) === 'monster' && c.def != null && (c.def < 0 || c.def > 5000)) return false;
  return true;
});

const byGroup = new Map();
for (const c of usable) {
  const g = frameGroup(c);
  if (!byGroup.has(g)) byGroup.set(g, []);
  byGroup.get(g).push(c);
}

const archetypeOf = (c) => c.archetype || '';
const score = (c) => {
  const sets = c.card_sets?.length || 0;
  const hasPrice = (c.card_prices?.[0]?.tcgplayer_price ?? 0) > 0.5;
  return sets * 10 + (hasPrice ? 3 : 0) + Math.min((c.desc || '').length / 400, 2);
};

const selected = new Map();
const archCount = new Map();
const raceCount = new Map();
const attrCount = new Map();

const tryAdd = (c, ignoreCaps = false) => {
  if (selected.has(c.id) || existing.has(c.id)) return false;
  const arch = archetypeOf(c), race = c.race || '-', attr = c.attribute || '-';
  if (!ignoreCaps) {
    if (arch && (archCount.get(arch) || 0) >= MAX_PER_ARCHETYPE) return false;
    if ((raceCount.get(race) || 0) >= MAX_PER_RACE) return false;
    if ((attrCount.get(attr) || 0) >= MAX_PER_ATTRIBUTE) return false;
  }
  selected.set(c.id, c);
  if (arch) archCount.set(arch, (archCount.get(arch) || 0) + 1);
  raceCount.set(race, (raceCount.get(race) || 0) + 1);
  if (kindOf(c) === 'monster') attrCount.set(attr, (attrCount.get(attr) || 0) + 1);
  return true;
};

// fill each group by score desc (popularity), then relax caps
for (const [group, quota] of Object.entries(QUOTAS)) {
  const list = (byGroup.get(group) || []).filter((c) => !selected.has(c.id) && !existing.has(c.id))
    .sort((a, b) => score(b) - score(a) || a.name.localeCompare(b.name));
  let need = quota;
  for (const c of list) {
    if (need <= 0) break;
    if (tryAdd(c, false)) need--;
  }
  if (need > 0) {
    for (const c of list) {
      if (need <= 0) break;
      if (tryAdd(c, true)) need--;
    }
  }
  if (need > 0) console.warn(`[expand500] group ${group} short by ${need}`);
}

const newCards = [...selected.values()];
if (newCards.length > ADD) newCards.length = ADD;
if (newCards.length !== ADD) {
  console.warn(`[expand500] picked ${newCards.length}, wanted ${ADD} — continuing with what we have`);
}

// --- Merge, tag kinds, sort ---
const merged = [...pool.cards];
for (const c of newCards) {
  merged.push({ id: c.id, name: c.name, kind: kindOf(c) });
}
const order = { monster: 0, spell: 1, trap: 2 };
merged.sort((a, b) => (order[a.kind] - order[b.kind]) || a.name.localeCompare(b.name));

const out = { comment: `Playable pool: ${merged.length} cards (100 scripted originals + ${merged.length - 100} curated additions; scripts generated for effects). Regenerate details with: npm run pool:extract`, cards: merged };
writeFileSync(POOL_FILE, JSON.stringify(out, null, 2) + '\n');

const kinds = {};
const groups = {};
merged.forEach((c) => { kinds[c.kind] = (kinds[c.kind] || 0) + 1; });
newCards.forEach((c) => { groups[frameGroup(c)] = (groups[frameGroup(c)] || 0) + 1; });
console.log(`Pool now: ${merged.length} cards (added ${newCards.length})`);
console.log('By kind:', JSON.stringify(kinds));
console.log('New by frameType:', JSON.stringify(groups));

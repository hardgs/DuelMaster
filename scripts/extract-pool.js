// Rebuilds src/game/card-data.json (the records of the pool cards) from the big cardsinfo.json.
// Run after editing src/game/card-pool.json:  npm run pool:extract
//
// Only the fields the game uses are copied. card_sets / card_prices (the bulk of the 21 MB source
// file) and alternate artworks are dropped: with 14,000+ cards the database would otherwise grow
// to ~25 MB and sql.js re-exports the whole file on every write.
import { readFileSync, writeFileSync } from 'fs';
import { resolve } from 'path';
import { PROJECT_ROOT } from '../src/config.js';

const pool = JSON.parse(readFileSync(resolve(PROJECT_ROOT, 'src/game/card-pool.json'), 'utf8'));
const all = JSON.parse(readFileSync(resolve(PROJECT_ROOT, 'cardsinfo.json'), 'utf8')).data;
const byId = new Map(all.map((c) => [c.id, c]));
const missing = pool.cards.filter((c) => !byId.has(c.id));
if (missing.length) { console.error('Not in cardsinfo.json:', missing.map((c) => `${c.id} ${c.name}`).join(', ')); process.exit(1); }

const text = (s) => (typeof s === 'string' ? s.replace(/\r\n?/g, '\n') : s);
const slim = (card) => ({
  id: card.id,
  name: card.name,
  type: card.type,
  humanReadableCardType: card.humanReadableCardType,
  frameType: card.frameType,
  desc: text(card.desc) || '',
  race: card.race,
  attribute: card.attribute,
  level: card.level,
  atk: card.atk,
  def: card.def,
  archetype: card.archetype,
  // extra deck / pendulum specifics
  typeline: card.typeline || [],
  linkval: card.linkval,
  linkmarkers: card.linkmarkers,
  scale: card.scale,
  pend_desc: text(card.pend_desc),
  monster_desc: text(card.monster_desc),
  // official TCG banlist status ("Forbidden" | "Limited" | "Semi-Limited"), if any
  banlist_info: card.banlist_info,
  card_images: card.card_images?.length ? [card.card_images[0]] : [],
});

const data = pool.cards.map((c) => {
  const card = byId.get(c.id);
  if (card.name !== c.name) console.warn(`name differs for ${c.id}: pool "${c.name}" vs data "${card.name}"`);
  return slim(card);
});
writeFileSync(resolve(PROJECT_ROOT, 'src/game/card-data.json'), JSON.stringify({ data }));
console.log(`Wrote ${data.length} cards to src/game/card-data.json`);

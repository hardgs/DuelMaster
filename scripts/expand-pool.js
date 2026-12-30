// Expands src/game/card-pool.json with 300 curated cards chosen from cardsinfo.json.
// Keeps every existing pool card (the scripted ones) untouched.
// Selection: category quotas -> popularity (reprint count) -> diversity caps (archetype/race/attribute).
// Run: node scripts/expand-pool.js   (then `npm run pool:extract` regenerates card-data.json)
import { readFileSync, writeFileSync } from 'fs';
import { resolve } from 'path';
import { PROJECT_ROOT } from '../src/config.js';

const POOL_FILE = resolve(PROJECT_ROOT, 'src/game/card-pool.json');
const INFO_FILE = resolve(PROJECT_ROOT, 'cardsinfo.json');

const ADD = 300;
// frameType -> how many NEW cards of that kind to add
const QUOTAS = {
  normal: 15,            // iconic vanilla monsters (flavor text)
  effect: 65,            // main-deck effect monsters (incl. pendulum effect)
  ritual: 8,             // ritual monsters
  fusion: 18,            // extra deck
  synchro: 16,
  xyz: 16,
  link: 10,
  spell: 95,
  trap: 57,
};
// Diversity caps for the automated pick
const MAX_PER_ARCHETYPE = 8;
const MAX_PER_RACE = 14;
const MAX_PER_ATTRIBUTE = 30;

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
  if (!['spell', 'trap', 'normal', 'effect', 'ritual', 'fusion', 'synchro', 'xyz', 'link'].includes(frameGroup(c))) return false;
  if (!c.card_images?.length || !c.desc) return false;
  if (kindOf(c) === null) return false;
  // sanity on stats for monsters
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
  const sets = c.card_sets?.length || 0;           // reprints ~ iconicity
  const hasPrice = (c.card_prices?.[0]?.tcgplayer_price ?? 0) > 0.5;
  return sets * 10 + (hasPrice ? 3 : 0) + Math.min((c.desc || '').length / 400, 2);
};

// --- Phase 1: iconic seed list by exact name (well-known cards people expect to find) ---
const SEED_NAMES = [
  // Iconic monsters
  'Dark Magician', 'Dark Magician Girl', 'Buster Blader', 'Gaia the Fierce Knight', 'Summoned Skull',
  'Celtic Guardian', 'Mystic Elf', 'Feral Imp', 'Giant Soldier of Stone', 'Curse of Dragon',
  'Sangan', 'Witch of the Black Forest', 'Mirror Force', 'Magic Cylinder', 'Call of the Haunted',
  // Elements / archetypes
  'Elemental HERO Stratos', 'Elemental HERO Shadow Mist', 'Elemental HERO Burstinatrix', 'Elemental HERO Avian',
  'Elemental HERO Bubbleman', 'Elemental HERO Sparkman', 'Elemental HERO Clayman', 'Elemental HERO Neos',
  'Cyber Dragon', 'Cyber Dragon Zwei', 'Cyber Dragon Core', 'Chimeratech Fortress Dragon', 'Cyber Twin Dragon',
  'Red-Eyes Black Dragon', 'Red-Eyes Darkness Dragon', 'Red-Eyes Flare Metal Dragon',
  'Number 39: Utopia', 'Number 17: Leviathan Dragon', 'Dark Rebellion Xyz Dragon', 'Number S39: Utopia the Lightning',
  'Stardust Dragon', 'Red Dragon Archfiend', 'Shooting Star Dragon', 'Black Rose Dragon', 'Ancient Fairy Dragon',
  'Junk Warrior', 'Junk Synchron', 'Quickdraw Synchron',
  'Dark Armed Dragon', 'Chaos Sorcerer', 'Blackwing - Kalut the Moon Shadow', 'Assault Blackwing - Raikiri the Rain Shower',
  'Sky Striker Ace - Raye', 'Sky Striker Mecha Modules - Multirole',
  'Ash Blossom & Joyous Spring', 'Ghost Ogre & Snow Rabbit', 'Effect Veiler', 'Droll & Lock Bird',
  'Maxx "C"', 'Gameciel, the Sea Serpent Kaiju', 'Thunder King, the Lightningstrike Kaiju',
  // Staples - spells
  'Pot of Desires', 'Pot of Extravagance', 'Pot of Prosperity', 'Twin Twisters', 'Cosmic Cyclone',
  'Mystical Space Typhoon', 'Raigeki', 'Dark Hole', 'Monster Reborn', 'Swords of Revealing Light',
  'Book of Moon', 'Forbidden Chalice', 'Lightning Storm', 'Foolish Burial', 'One for One!',
  'Reinforcement of the Army', 'Terraforming', 'Set Rotation', 'Metaverse', 'Solemn Judgment',
  // Staples - traps
  'Solemn Strike', 'Solemn Warning', 'Infinite Impermanence', 'Torrential Tribute', 'Compulsory Evacuation Device',
  'Bottomless Trap Hole', 'Treacherous Trap Hole', 'Quaking Mirror Force', 'Storming Mirror Force',
  'Skill Drain', 'There Can Be Only One', 'Dimensional Barrier', 'Evenly Matched', 'Red Reboot',
  // Hand traps done; extra iconic boss cards
  'Five-Headed Dragon', 'Cyber End Dragon', 'Rainbow Dragon', 'Hammer Shot', 'Fissure',
  'Man-Eater Bug', 'Hane-Hane', 'La Jinn the Mystical Genie of the Lamp', 'Ryu-Kishin', 'Wall of Illusion',
  '7 Completed', 'Fusion Sword Murasame Blade', 'Malefic Blue-Eyes White Dragon', 'Dragons Collide',
  'Blue-Eyes Alternative White Dragon', 'Blue-Eyes Spirit Dragon', 'Azure-Eyes Silver Dragon', 'Dragon Shrine',
  'The Melody of Awakening Dragon', 'Chaos Dragon Levianeer', 'Chaos Emperor Dragon - Envoy of the End',
  'Thunder Dragon', 'Thunder Dragondark', 'Thunder Dragonhawk', 'Thunder Dragon Colossus',
  'Orcust Grim Galley', 'Orcust Brass Armadillo', 'Galatea, the Orcust Automaton', 'Longirsu, the Orcust Orchis',
  'Crusadia Arbiter', 'Crusadia Maximus', 'World Legacy Guardragon', 'Guardragon Elpy', 'Guardragon Pisty',
  'Sky Striker Ace - Kagari', 'Sky Striker Ace - Shizuku', 'Sky Striker Airspace - Area Zero',
  'Salamangreat Almiraj', 'Salamangreat Sunlight Wolf', 'Salamangreat Miragestallio', 'Salamangreat Blaze Dragon',
  'Transcendosaurus Gastrotail', 'Transcendosaurus Drago Loader',
  'Excavated Silverarm', 'Ancient Warriors Saga - Sun Tzu',
  'Naturia Beast', 'Naturia Barkion', 'Mistar Boy', 'Predaplant Dragostapelia',
  'Apollousa, Bow of the Goddess', 'Hiita the Fire Charmer, Clear Mind', 'Wynn the Wind Charmer, Verdant',
  'Knightmare Phoenix', 'Knightmare Unicorn', 'Tri-Gate Wizard', 'Heavymetalfoes Electrumite',
  'Isolde, Two Tales of the Noble Knights', 'Cherubini, Ebon Angel of the Burning Abyss',
  'Beatrice, Lady of the Burning Abyss', 'Dante, Traveler of the Burning Abyss', 'Farfa, Malebranche of the Burning Abyss',
  'Barbar', 'Borrel Dragon', 'Borreload Dragon', 'Borrelsword Dragon', 'Guardragon Agarpain',
  'Evil Twin\'s Trouble Sunny', 'Live Twin Ki-sikil', 'Live Twin Lil-la', 'Evil Twin Ki-sikil & Lil-la',
  'Dinowrestler Pankratops', 'Weather Painter Rainbow', 'Mekk-Knight of the Morning Star',
  'World Chalice Guardragon Almarduke', 'Prank-Kids Dropsies', 'Prank-Kids Fansies', 'Prank-Kids Rocksies',
  'Prank-Kids Bowies', 'Prank-Kids Panorama', 'My Body as a Shield', 'Breakthrough Skill', 'Fiendish Chain',
  'Necrovalley', 'Gravekeepers Recruiter', 'Gravekeepers Oracle', 'Gravekeepers Shaman',
  'Chronograph Sorcerer', 'Timegazing Magician', 'Space-Time Police', 'Mythical Beast Jackal King',
  'Supay', 'Supay Duskchanter', 'I getP', 'Obelisk the Tormentor', 'Slifer the Sky Dragon', 'The Winged Dragon of Ra',
];

const seedIds = new Set();
for (const name of SEED_NAMES) {
  const found = usable.find((c) => c.name === name && !existing.has(c.id));
  if (found) seedIds.add(found.id);
}

// --- Phase 2: fill quotas: seeds first (by group), then popularity-ranked fill with diversity caps ---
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

// group seeds
for (const c of usable) if (seedIds.has(c.id)) tryAdd(c, false);

// fill each group by score desc (popularity), seeds already in `selected`
for (const [group, quota] of Object.entries(QUOTAS)) {
  const list = (byGroup.get(group) || []).filter((c) => !selected.has(c.id) && !existing.has(c.id))
    .sort((a, b) => score(b) - score(a) || a.name.localeCompare(b.name));
  const have = [...selected.values()].filter((c) => frameGroup(c) === group).length;
  let need = quota - have;
  for (const c of list) {
    if (need <= 0) break;
    if (tryAdd(c, false)) need--;
  }
  // relax caps if still short
  if (need > 0) {
    for (const c of list) {
      if (need <= 0) break;
      if (tryAdd(c, true)) need--;
    }
  }
  if (need > 0) console.warn(`[expand] group ${group} short by ${need}`);
}

const newCards0 = [...selected.values()];
if (newCards0.length > ADD) {
  // trim overflow: drop lowest-score picks from groups that exceeded quota
  const counts = {};
  for (const c of newCards0) counts[frameGroup(c)] = (counts[frameGroup(c)] || 0) + 1;
  const droppable = newCards0
    .filter((c) => counts[frameGroup(c)] > QUOTAS[frameGroup(c)] && !seedIds.has(c.id))
    .sort((a, b) => score(a) - score(b));
  for (const c of droppable) {
    if (newCards0.length <= ADD) break;
    const gi = newCards0.indexOf(c);
    newCards0.splice(gi, 1);
    counts[frameGroup(c)]--;
  }
  if (newCards0.length > ADD) newCards0.length = ADD;
}
const newCards = newCards0;
if (newCards.length !== ADD) {
  console.warn(`[expand] picked ${newCards.length}, wanted ${ADD} — continuing with what we have`);
}

// --- Merge, tag kinds, sort ---
const merged = [...pool.cards];
for (const c of newCards) {
  merged.push({ id: c.id, name: c.name, kind: kindOf(c) });
}
const order = { monster: 0, spell: 1, trap: 2 };
merged.sort((a, b) => (order[a.kind] - order[b.kind]) || a.name.localeCompare(b.name));

const out = { comment: `Playable pool: ${merged.length} cards (100 scripted originals + ${newCards.length} curated additions). Regenerate details with: npm run pool:extract`, cards: merged };
writeFileSync(POOL_FILE, JSON.stringify(out, null, 2) + '\n');

// summary
const kinds = {};
const groups = {};
merged.forEach((c) => { kinds[c.kind] = (kinds[c.kind] || 0) + 1; });
newCards.forEach((c) => { groups[frameGroup(c)] = (groups[frameGroup(c)] || 0) + 1; });
console.log(`Pool now: ${merged.length} cards`);
console.log('By kind:', JSON.stringify(kinds));
console.log('New by frameType:', JSON.stringify(groups));

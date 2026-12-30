// Generates card effect scripts for the whole playable pool (v3 — near-total coverage).
// For every pool card WITHOUT a hand-written Lua script and WITH an effect-bearing
// description, this parses the printed text into known effect patterns and emits a
// working `defineCard` module into src/game/scripts/gen/<id>.js plus gen/meta.json.
// Auto-targeting / approximations are deterministic and flagged in meta.json.
// Run: node scripts/generate-effect-scripts.js   (then `npm run build:cards`)
import { readFileSync, writeFileSync, mkdirSync, rmSync, existsSync, readdirSync } from 'fs';
import { resolve, join } from 'path';
import vm from 'vm';
import { PROJECT_ROOT } from '../src/config.js';

const GEN_DIR = resolve(PROJECT_ROOT, 'src/game/scripts/gen');
const DATA_FILE = resolve(PROJECT_ROOT, 'src/game/card-data.json');
const POOL_FILE = resolve(PROJECT_ROOT, 'src/game/card-pool.json');
const LUA_DIR = resolve(PROJECT_ROOT, 'lua/cards');

const pool = JSON.parse(readFileSync(POOL_FILE, 'utf8'));
const poolIds = new Set(pool.cards.map((c) => c.id));
const data = JSON.parse(readFileSync(DATA_FILE, 'utf8')).data.filter((c) => poolIds.has(c.id));
const handWritten = new Set(existsSync(LUA_DIR) ? readdirSync(LUA_DIR).filter((f) => f.endsWith('.lua')).map((f) => parseInt(f, 10)) : []);

let generated = 0;
let patternHits = {};
const meta = {};

const n = (s) => parseInt(s, 10) || 0;
const esc = (s) => JSON.stringify(String(s || ''));
const OPPO = 'g.opponentOf(g.player)';
const STRONGEST_OPP = `g.monsters(${OPPO}).filter((h) => !h.raw.faceDown).sort((a, b) => b.atk - a.atk)[0]`;
const STRONGEST_OPP_ANY = `g.monsters(${OPPO}).sort((a, b) => b.atk - a.atk)[0]`;
const STRONGEST_OWN = `g.monsters(g.player).filter((h) => !h.raw.faceDown).sort((a, b) => b.atk - a.atk)[0]`;
const SELF_UID = 'g.card?.uid';
const isT = (card) => card.type === 'Trap Card';
const isS = (card) => card.type === 'Spell Card';

function T(out, kind, code, description, approx = false) {
  patternHits[kind] = (patternHits[kind] || 0) + 1;
  out.push({ kind, code, description, approx });
}

// ------------------------------------------------------------------ code helpers
/** filter code for a qualifier {names, race, attribute, type, levelMax, levelMin, atkMax, atkMin, isNormal, isRitual, isExtra} */
function qualFilter(q) {
  const checks = [];
  if (q.names && q.names.length) checks.push(`[${JSON.stringify(q.names.map((w) => String(w).toLowerCase()))}].some((nm) => h.name.toLowerCase().includes(nm))`);
  if (q.race) checks.push(`String(h.race || '').toLowerCase() === ${esc(String(q.race).toLowerCase())}`);
  if (q.attribute) checks.push(`String(h.attribute || '').toLowerCase() === ${esc(String(q.attribute).toLowerCase())}`);
  if (q.type === 'monster') checks.push(`h.isMonster()`);
  if (q.type === 'spell') checks.push(`h.isSpell()`);
  if (q.type === 'trap') checks.push(`h.isTrap()`);
  if (q.type === 'spelltrap') checks.push(`(h.isSpell() || h.isTrap())`);
  if (q.type === 'ritual') checks.push(`h.isRitual()`);
  if (q.type === 'fieldspell') checks.push(`h.isFieldSpell()`);
  if (q.type === 'extramonster') checks.push(`h.isExtraDeckMonster()`);
  if (q.type === 'fusion') checks.push(`h.isFusion()`);
  if (q.type === 'normal') checks.push(`h.isNormal()`);
  if (q.isNormal) checks.push(`h.isNormal()`);
  if (q.levelMax !== undefined) checks.push(`Number(h.level || 0) <= ${q.levelMax}`);
  if (q.levelMin !== undefined) checks.push(`Number(h.level || 0) >= ${q.levelMin}`);
  if (q.atkMax !== undefined) checks.push(`Number(h.baseAtk ?? h.atk ?? 0) <= ${q.atkMax}`);
  if (q.atkMin !== undefined) checks.push(`Number(h.baseAtk ?? h.atk ?? 0) >= ${q.atkMin}`);
  if (!checks.length) return null;
  return `(h) => ${checks.join(' && ')}`;
}

/** js expression: first matching card from a location */
function pick(q, loc = 'deck', player = 'g.player') {
  const f = qualFilter(q);
  if (loc === 'deck') return `g.deck(${player}${f ? `, ${f}` : ''})[0]`;
  if (loc === 'hand') return `g.hand(${player}${f ? `, ${f}` : ''})[0]`;
  if (loc === 'grave') return `g.grave(${player}${f ? `, ${f}` : ''})[0]`;
  if (loc === 'extra') return `g.extraDeck(${player}${f ? `, ${f}` : ''})[0]`;
  if (loc === 'banished') return `g.banished(${player}${f ? `, ${f}` : ''})[0]`;
  if (loc === 'monsters') return `g.monsters(${player}${f ? `, ${f}` : ''})[0]`;
  return `g.cards({ player: ${player}, location: ${esc(loc)}${f ? `, filter: ${f}` : ''} })[0]`;
}

/** keyword list for name matching extracted from printed text */
function nameKeywords(d, after, until) {
  const seg = d.slice(d.indexOf(after) + after.length, until ? d.indexOf(until) : undefined) || '';
  const m = seg.match(/"([^"]+)"/);
  if (m) return [m[1].toLowerCase()];
  const words = seg.replace(/\n/g, ' ').replace(/[^a-z\- ']/g, ' ').trim().split(/\s+/);
  const stop = new Set(['monster', 'card', 'cards', 'monster(s)', 'with', 'the', 'a', 'an', 'from', 'your', 'or', 'and', 'of', 'level', 'atk', 'def', 'type', 'each', '1', 'one', 'in', 'that', 'hand', 'deck', 'graveyard', 'gy', 'spell', 'trap', 'extra', 'their']);
  const kw = words.filter((w) => w.length > 2 && !stop.has(w));
  return kw.slice(0, 2).map((w) => w);
}

/** detach k materials from an Xyz monster (raw.materials) — returns true if done */
function detachCode(k) {
  return `const mats = ((g.card && g.card.raw && g.card.raw.materials) || []).map((id) => g.find(id)).filter(Boolean);
    if (mats.length < ${k}) return;
    for (let i = 0; i < ${k}; i++) { const mat = mats[i]; if (!mat) break;
      g.card.raw.materials = (g.card.raw.materials || []).filter((id) => id !== mat.raw.instanceId);
      g.sendToGrave(mat); }`;
}

/** equip spell helper: target a face-up monster (optionally race-restricted), flag it, continuous stat, destroy on leave */
function equipSpell(card, d, out, { race, atk, def, statFn, onGrave, controlSteal } = {}) {
  const raceCheck = race ? ` && String(h.race || '').toLowerCase() === ${esc(race.toLowerCase())}` : '';
  const cand = `g.cards({ player: 'both', location: 'monster', faceUp: true, filter: (h) => ${SELF_UID ? 'true' : 'true'}${raceCheck} })`;
  const gainTxt = statFn ? 'it gains stats based on the game state' : `It gains ${[atk ? `${atk} ATK` : '', def ? `${def} DEF` : ''].filter(Boolean).join(' and ') || 'stats'}.`;
  const flagSet = controlSteal
    ? `if (ts.length) { g.setFlag(g.card, 'equip', ts[0].uid); g.setFlag(g.card, 'steal', true); } else { g.destroy(g.card); }`
    : `if (ts.length) g.setFlag(g.card, 'equip', ts[0].uid); else g.destroy(g.card);`;
  const descBits = [`Equip to 1 face-up monster${race ? ` (${race})` : ''}.`, gainTxt];
  if (controlSteal) descBits.push('While equipped, that monster cannot attack or change its battle position (control-change approximation).');
  if (onGrave) descBits.push(onGrave.desc);
  T(out, 'activate', `c.activate({
    description: ${esc(descBits.join(' '))},
    condition: (g) => g.cards({ player: 'both', location: 'monster', faceUp: true }).some((h) => true${raceCheck}),
    operation: async (g) => {
      const ts = await g.selectCards({ from: ${cand}, min: 1, max: 1, title: 'Select 1 monster to equip' });
      ${flagSet}
    },
  });`, descBits.join(' '), true);
  const statExpr = statFn || { atk: atk || 0, def: def || 0 };
  T(out, 'continuous', `c.continuous({
    range: ['spell'], stat: ${JSON.stringify(statExpr).replace(/"(\w+)":/g, '$1: ').replace(/"/g, "'")},
    appliesTo: (g, t) => t.uid === g.flag(g.card, 'equip'),
    description: ${esc(gainTxt)},
  });`, gainTxt, true);
  if (controlSteal) {
    T(out, 'continuous', `c.continuous({
      range: ['spell'], props: ['cannot_attack', 'cannot_change_position'],
      appliesTo: (g, t) => t.uid === g.flag(g.card, 'equip') && g.flag(g.card, 'steal'),
      description: 'The equipped monster cannot attack or change its battle position.',
    });`, 'The equipped monster cannot attack or change its battle position.', true);
  }
  T(out, 'trigger', `c.trigger({
    event: 'left_field', range: ['spell'], mandatory: true,
    condition: (g) => g.event.card && g.event.card.uid === g.flag(g.card, 'equip'),
    operation: (g) => { g.destroy(g.card); },
  });`, 'When the equipped monster leaves the field: destroy this card.', true);
  if (onGrave) {
    T(out, 'trigger', `c.trigger({
    event: 'sent_to_grave', range: ['grave'], mandatory: true,
    condition: (g) => g.event.card === g.card && g.event.from === 'spell',
    operation: async (g) => { ${onGrave.code} },
  });`, onGrave.desc, true);
  }
}

/** Parse one card description into effect specs. Returns [] when nothing is safely automatable. */
function parseEffects(card) {
  const d = (card.desc || '').replace(/\r\n/g, '\n').toLowerCase();
  const type = card.type || '';
  const isSpell = type === 'Spell Card';
  const isTrap = type === 'Trap Card';
  const isMonster = type.includes('Monster');
  const isField = isSpell && String(card.race || '').toLowerCase() === 'field';
  const out = [];
  const once = /once per turn|once during each turn/.test(d);

  const A = (code, desc, approx = true) => {
    if (isMonster) T(out, 'ignition', code, desc, approx);
    else T(out, 'activate', code, desc, approx);
  };
  const speed = isTrap ? 2 : (isSpell && /quick-play/.test(d) ? 2 : 1);

  // =============================================================== MONSTERS
  if (isMonster) {
    // ---- hand-discard hand-trap negation family (Ash Blossom, Effect Veiler, D.D. Crow, ...)
    if (/you can discard this card/.test(d) || (/discard this card/.test(d) && /(quick effect|during your opponent)/.test(d)) || /send this card.*?to the (?:graveyard|gy)/.test(d)) {
      const negateEffect = /negate.*(?:activation|effect|summon)/.test(d);
      const destroyIt = /send this card from your hand to the gy/.test(d) && /destroy/.test(d);
      const costCode = 'g.sendToGrave(g.card, { reason: "cost" });';
      if (negateEffect && !/place|counter/.test(d) || /negate that effect/.test(d)) {
        const what = /monster effect/.test(d) ? 'a monster effect' : /spell card/.test(d) ? 'a Spell Card' : /trap/.test(d) ? 'a Trap Card' : 'an effect';
        T(out, 'quick', `c.quick({
    range: ['hand'],
    description: ${esc(card.desc.split('\n')[0])},
    condition: (g) => !!g.chainLink && g.chainLink.player !== g.player,
    cost: (g) => { ${costCode} },
    operation: (g) => { g.negate(g.chainLink, { destroy: false }); },
  });`, `Discard this card: negate ${what} activated by your opponent.`, false);
      } else if (/destroy (?:that|the) (?:card|monster)|destroy that target/.test(d) || destroyIt) {
        T(out, 'quick', `c.quick({
    range: ['hand'],
    description: ${esc(card.desc.split('\n')[0])},
    condition: (g) => !!g.chainLink && g.chainLink.player !== g.player && !!g.chainLink.card,
    cost: (g) => { ${costCode} },
    operation: (g) => { if (g.chainLink.card.location === 'monster' || g.chainLink.card.location === 'spell' || g.chainLink.card.location === 'field') g.destroy(g.chainLink.card); },
  });`, 'Send this card from your hand to the GY: destroy the card that activated its effect.', true);
      } else if (/you take no battle damage/.test(d)) {
        T(out, 'trigger', `c.trigger({
    event: 'attack_declared', range: ['hand'], speed: 2,
    description: ${esc(card.desc.split('\n')[0])},
    condition: (g) => g.eventCard && g.eventCard.controller !== g.player,
    operation: (g) => { g.noBattleDamage(g.player); },
  });`, 'Discard this card: you take no battle damage from the attacking battle this turn.', true);
      } else if (/each time your opponent special summons/.test(d) && /draw 1 card/.test(d)) {
        T(out, 'quick', `c.quick({
    range: ['hand'],
    description: ${esc(card.desc.split('\n')[0])},
    condition: (g) => true,
    cost: (g) => { g.sendToGrave(g.card, { reason: 'cost' }); g.setFlag(g.card, 'maxx', g.turn); },
    operation: (g) => {},
  });`, 'Send this card from hand to the GY: draw 1 card each time your opponent Special Summons this turn.', true);
        T(out, 'trigger', `c.trigger({
    event: 'special_summoned', range: ['grave'],
    description: 'Each time your opponent Special Summons this turn: draw 1 card.',
    condition: (g) => g.flag(g.card, 'maxx') === g.turn && g.eventCard && g.eventCard.controller !== g.player,
    operation: (g) => { g.draw(g.player, 1); },
  });`, 'Each time your opponent Special Summons this turn: draw 1 card.', true);
      } else if (/banish/.test(d) && /opponent'?s gy/.test(d)) {
        T(out, 'quick', `c.quick({
    range: ['hand'],
    description: ${esc(card.desc.split('\n')[0])},
    condition: (g) => g.grave(${OPPO}).length > 0,
    cost: (g) => { g.sendToGrave(g.card, { reason: 'cost' }); },
    operation: async (g) => {
      const gs = g.grave(${OPPO});
      if (!gs.length) return;
      const ts = await g.selectCards({ from: gs, min: 1, max: 1, title: 'Banish 1 card from your opponent\\'s GY' });
      if (ts.length) g.banish(ts[0]);
    },
  });`, 'Discard this card: banish 1 card from your opponent\'s GY.', true);
      } else if (/reveal 1 card in your extra deck/.test(d) || /look at your opponent's extra deck/.test(d)) {
        T(out, 'quick', `c.quick({
    range: ['hand'],
    description: ${esc(card.desc.split('\n')[0])},
    condition: (g) => g.extraDeck(${OPPO}).length > 0 && g.extraDeck(g.player).length > 0,
    cost: (g) => { g.sendToGrave(g.card, { reason: 'cost' }); },
    operation: async (g) => {
      const ex = g.extraDeck(g.player);
      const ts = await g.selectCards({ from: ex, min: 1, max: 1, title: 'Reveal 1 card in your Extra Deck' });
      if (!ts.length) return;
      g.reveal(ts);
      const dup = g.extraDeck(${OPPO}).filter((h) => h.id === ts[0].id);
      if (dup.length) { g.banish(dup, { faceDown: false }); g.log('Banished all copies of ' + ts[0].name + ' from the opponent\\'s Extra Deck.'); }
    },
  });`, 'Discard this card: reveal 1 card in your Extra Deck, then banish all copies of it in your opponent\'s Extra Deck.', true);
      } else if (/apply this effect this turn|apply these effects/.test(d)) {
        T(out, 'quick', `c.quick({
    range: ['hand'],
    description: ${esc(card.desc.split('\n')[0])},
    condition: (g) => true,
    cost: (g) => { g.sendToGrave(g.card, { reason: 'cost' }); },
    operation: (g) => { g.noBattleDamage(g.player); g.log('For the rest of this turn, your LP cannot drop (approximation).'); },
  });`, 'Discard this card: for the rest of this turn you take no battle damage (approximation).', true);
      }
    }

    // ---- "You can discard this card" ignition search / SS families (Thunder Dragon etc.)
    if (/you can discard this card/.test(d) && out.length === 0) {
      const addUp = d.match(/add (?:up to )?(\d+) "([^"]+)"(?: monster)?s? from your deck to your hand/);
      if (addUp) {
        const kw = addUp[2].toLowerCase();
        T(out, 'ignition', `c.ignition({
    range: ['hand'],
    description: 'Discard this card: add up to ${addUp[1]} "${addUp[2]}" from your Deck to your hand.',
    condition: (g) => g.deck(g.player).some((h) => h.name.toLowerCase().includes(${esc(kw)}) && h.uid !== g.card?.uid),
    cost: (g) => { g.discard(g.card, { reason: 'cost' }); },
    operation: async (g) => {
      const pool = g.deck(g.player).filter((h) => h.name.toLowerCase().includes(${esc(kw)}));
      if (!pool.length) return;
      const ts = await g.selectCards({ from: pool, min: 1, max: ${n(addUp[1])}, title: 'Add up to ${addUp[1]} "${addUp[2]}" to your hand' });
      if (ts.length) { g.toHand(ts); g.shuffle(g.player); }
    },
  });`, `Discard this card: add up to ${addUp[1]} "${addUp[2]}" from your Deck to your hand.`, false);
      } else if (/special summon 1 (?:of your )?"?([^".\n]+?)"? (?:monsters? )?(?:that (?:is|are) banished|that is banished|from your (?:gy|graveyard)|in your (?:gy|graveyard))/.test(d)) {
        const kw = (/special summon 1 (?:of your )?"([^"]+)"/.exec(d) || [])[1]?.toLowerCase();
        T(out, 'ignition', `c.ignition({
    range: ['hand'],
    description: 'Discard this card: Special Summon 1 matching monster from your GY or banishment.',
    condition: (g) => ${kw ? `g.grave(g.player).some((h) => h.isMonster() && h.name.toLowerCase().includes(${esc(kw)})) || g.banished(g.player).some((h) => h.isMonster() && h.name.toLowerCase().includes(${esc(kw)}))` : 'g.grave(g.player).some((h) => h.isMonster())'},
    cost: (g) => { g.discard(g.card, { reason: 'cost' }); },
    operation: async (g) => {
      if (g.freeMonsterZones(g.player) < 1) return;
      const pool = [...g.grave(g.player).filter((h) => h.isMonster()${kw ? ` && h.name.toLowerCase().includes(${esc(kw)})` : ''}), ...g.banished(g.player).filter((h) => h.isMonster()${kw ? ` && h.name.toLowerCase().includes(${esc(kw)})` : ''})].filter((h) => h.uid !== g.card?.uid);
      if (!pool.length) return;
      const ts = await g.selectCards({ from: pool, min: 1, max: 1, title: 'Special Summon 1 matching monster' });
      if (ts.length) g.specialSummon(ts[0]);
    },
  });`, 'Discard this card: Special Summon 1 matching monster from your GY or banishment.', true);
      } else if (/add 1 "([^"]+)"(?: monster)? from your deck/.test(d) || /add (?:1|up to 2) "([^"]+)"/.test(d)) {
        const kw = (/add 1 "([^"]+)"(?: monster)? from your deck/.exec(d) || /add (?:1|up to 2) "([^"]+)"/.exec(d) || [])[1]?.toLowerCase();
        T(out, 'ignition', `c.ignition({
    range: ['hand'],
    description: ${esc('Discard this card: add 1 "' + (kw || 'matching') + '" card from your Deck to your hand.')},
    condition: (g) => g.deck(g.player).some((h) => h.name.toLowerCase().includes(${esc(kw || '')})),
    cost: (g) => { g.discard(g.card, { reason: 'cost' }); },
    operation: async (g) => {
      const pool = g.deck(g.player).filter((h) => h.name.toLowerCase().includes(${esc(kw || '')}));
      if (!pool.length) return;
      const ts = await g.selectCards({ from: pool, min: 1, max: 1, title: 'Add 1 card to your hand' });
      if (ts.length) { g.toHand(ts); g.shuffle(g.player); }
    },
  });`, `Discard this card: add 1 matching card from your Deck to your hand.`, true);
      }
    }

    // ---- continuous stat boosts / protections (self or groups)
    if (out.length === 0 && /this card gains \d+ atk/.test(d)) {
      const m = d.match(/this card gains (\d+) atk(?: ?\/? ?(?:and )?(\d+) def)?/);
      const forEach = d.match(/for each (.+?)(?:\.|,|$)/);
      if (!forEach || /for each (?:equip card|equip)/.test(d)) {
        const perEquip = /for each equip/.test(d);
        const atk = n(m[1]);
        const def = n(m[2] || 0);
        const stat = perEquip
          ? `{ atk: (g, t) => g.spellTraps(g.player).filter((st) => g.flag(st, 'equip') === t.uid).length * ${atk} }`
          : `{ atk: ${atk}${def ? `, def: ${def}` : ''} }`;
        T(out, 'continuous', `c.continuous({ stat: ${stat}, appliesTo: (g, t) => t.uid === ${SELF_UID}, description: ${esc(card.desc)} });`,
          perEquip ? `This card gains ${atk} ATK for each Equip Card equipped to it.` : `This card gains ${atk} ATK${def ? ` and ${def} DEF` : ''}.`, false);
      }
    }
    if (out.length === 0 && /(all |these )?"?(\w[\w '-]*?)"? monsters? (?:you control|on the field) (?:each )?gain (\d+) atk/.test(d) && isMonster && !/for each/.test(d)) {
      // e.g. "All WATER monsters on the field gain 500 ATK" printed on the monster itself
      const m = d.match(/"?(\w[\w '-]*?)"? monsters? (?:you control|on the field) (?:each )?gain (\d+) atk(?: ?\/? ?(?:and )?(\d+) def)?/);
      const kw = m[1] && !['all', 'these', 'face-up'].includes(m[1]) ? m[1].toLowerCase() : null;
      const atk = n(m[2]);
      const def = n(m[3] || 0);
      const filter = [
        kw ? `h.name.toLowerCase().includes(${esc(kw)})` : null,
        'String(h.race||"").toLowerCase() === String(g.card.race||"").toLowerCase()',
      ].filter(Boolean).join(' || ');
      T(out, 'continuous', `c.continuous({ stat: { atk: ${atk}${def ? `, def: ${def}` : ''} }, appliesTo: (g, t) => g.monsters('both').some((h) => h.uid === t.uid) && (${filter}), description: ${esc(card.desc)} });`,
        `Matching monsters gain ${atk} ATK${def ? `/${def} DEF` : ''}.`, true);
    }

    // ---- protections
    const prot = [];
    if (/cannot be destroyed by battle/.test(d)) prot.push('indestructible_battle');
    if (/cannot be destroyed by card effects|unaffected by (?:your opponent's )?card effects|unaffected by other cards/.test(d)) prot.push('indestructible_effect');
    if (/cannot be targeted by (?:card effects|opponent'?s? (?:effects|attacks))|your opponent cannot target/.test(d)) prot.push('cannot_be_targeted');
    if (/cannot be destroyed by battle/.test(d) && prot.length && out.length === 0) {
      const appliesSelf = !/all .* you control|dragons? monsters?/.test(d);
      T(out, 'continuous', `c.continuous({ props: [${prot.map((p) => `'${p}'`).join(', ')}]${appliesSelf ? '' : `, appliesTo: (g, t) => t.uid === ${SELF_UID}`}, description: ${esc(card.desc)} });`,
        prot.map((p) => ({ indestructible_battle: 'Cannot be destroyed by battle.', indestructible_effect: 'Cannot be destroyed by card effects.', cannot_be_targeted: 'Cannot be targeted by opponent effects.' }[p])).join(' '), true);
    }

    // ---- piercing + on-battle-damage triggers
    if (/inflict piercing battle damage|piercing battle damage|during battle between this attacking card and a defense position monster/.test(d) && out.length === 0) {
      T(out, 'continuous', `c.continuous({ props: ['piercing'], appliesTo: (g, t) => t.uid === ${SELF_UID}, description: 'If this card attacks a Defense Position monster, inflict piercing battle damage.' });`,
        'If this card attacks a Defense Position monster, inflict piercing battle damage.', false);
    }
    if (/(?:if|when) this card inflicts battle damage/.test(d)) {
      const body = /draw (\d+) card/.test(d) ? `g.draw(g.player, ${n(d.match(/draw (\d+) card/)[1])});`
        : /banish/.test(d) ? `const gs = g.grave(${OPPO}).filter((h) => h.isMonster()).slice(0, 2); if (gs.length) g.banish(gs);`
        : /declare 1 type of card/.test(d) ? `const hand = g.hand(${OPPO}); if (hand.length) g.discard(hand[g.random(hand.length)], { reason: 'effect' });`
        : `g.draw(g.player, 1);`;
      T(out, 'trigger', `c.trigger({
    event: 'damage_dealt',
    description: 'If this card inflicts battle damage to your opponent: apply its bonus.',
    condition: (g) => g.event.by === ${SELF_UID} || (g.eventCard && g.eventCard.uid === ${SELF_UID}) || (g.attack && g.attack.attacker && g.attack.attacker.uid === ${SELF_UID}),
    operation: (g) => { ${body} },
  });`, 'When this card inflicts battle damage: apply its bonus effect.', true);
    }

    // ---- on-summon triggers (add from deck / special summon / destroy / banish / reveal)
    if (/(?:when|if) (?:this card is |summoned this way:? )?(?:normal or special |normal or flip |normal(?:ly)? |flip |special |synchro |xyz |link |fusion |tribute |being )?summoned/.test(d) && out.length === 0) {
      const selfCond = `condition: (g) => g.eventCard && g.eventCard.uid === ${SELF_UID},`;
      if (/you can draw (\d+) cards?/.test(d)) {
        const cnt = n(d.match(/you can draw (\d+) cards?/)[1]);
        T(out, 'trigger', `c.trigger({
    event: 'summoned', ${selfCond}
    description: 'When this card is Summoned: draw ${cnt} card${cnt > 1 ? 's' : ''}.',
    condition: (g) => g.canDraw(g.player, ${cnt}),
    operation: (g) => { g.draw(g.player, ${cnt}); },
  });`, `When this card is Summoned: draw ${cnt} card${cnt > 1 ? 's' : ''}.`, false);
      } else if (/add 1 .*(?:from your deck|in your deck) (?:to your hand)?|add 1 .*(?:ritual monster|ritual spell|spell\/trap)/.test(d)) {
        const isRitualSearch = /ritual monster|ritual spell/.test(d);
        const kw = isRitualSearch ? [] : nameKeywords(d, 'add 1', 'from your deck');
        const filter = qualFilter({ names: kw.length ? kw : null, type: /ritual spell|ritual monster/.test(d) ? 'ritual' : /ritual/.test(d) ? 'ritual' : /spell\/trap/.test(d) ? 'spelltrap' : null }) || '(h) => true';
        const label = kw.length ? kw.join(' ') : 'matching';
        T(out, 'trigger', `c.trigger({
    event: 'summoned', ${selfCond}
    description: 'When this card is Summoned: add 1 ${label} card from your Deck to your hand.',
    condition: (g) => g.deck(g.player).some(${filter}),
    operation: async (g) => {
      const pool = g.deck(g.player).filter(${filter});
      if (!pool.length) return;
      const ts = await g.selectCards({ from: pool, min: 1, max: 1, title: 'Add 1 ${label} card to your hand' });
      if (ts.length) { g.toHand(ts); g.shuffle(g.player); }
    },
  });`, 'When this card is Summoned: add 1 matching card from your Deck to your hand.', true);
      } else if (/special summon 1 .*from your (deck|hand|graveyard|gy)/.test(d)) {
        const from = /from your grave(?:yard)?|from your gy/.test(d) ? 'grave' : /from your deck/.test(d) ? 'deck' : 'hand';
        const lv = d.match(/level (\d+) or lower/);
        const raceM = d.match(/(?:special summon 1 )((?:\w+-?\s?){1,2}) monster/);
        const race = raceM ? raceM[1].trim().toLowerCase() : null;
        const q = { type: 'monster', levelMax: lv ? n(lv[1]) : undefined, race: race && !['level', 'the'].includes(race) ? race.replace(/-type$/, '') : undefined };
        T(out, 'trigger', `c.trigger({
    event: 'summoned', ${selfCond}
    description: 'When this card is Summoned: Special Summon 1 matching monster from your ${from}.',
    condition: (g) => g.freeMonsterZones(g.player) > 0 && !!(${pick(q, from)}),
    operation: async (g) => {
      const pool = g.cards({ player: g.player, location: ${esc(from)}, filter: ${qualFilter(q) || '(h) => h.isMonster()'} });
      if (!pool.length) return;
      const ts = await g.selectCards({ from: pool, min: 1, max: 1, title: 'Special Summon 1 monster from your ${from}' });
      if (ts.length) g.specialSummon(ts[0], { position: ${/defense/.test(d) ? `'defense'` : `'attack'`} });
    },
  });`, 'When this card is Summoned: Special Summon 1 matching monster.', true);
      } else if (/destroy (?:all cards on the field|up to \d+ spell\/trap)/.test(d)) {
        T(out, 'trigger', `c.trigger({
    event: 'summoned', ${selfCond}
    description: 'When this card is Summoned: destroy all cards on the field.',
    operation: (g) => { g.destroy(g.cards({ player: 'both', location: ['monster', 'spell', 'field'] }).filter((h) => h.uid !== ${SELF_UID})); },
  });`, 'When this card is Summoned: destroy all other cards on the field.', false);
      } else if (/target (\d+|up to \d+) (?:spell\/trap cards? )?(?:on the field|your opponent controls)/.test(d) && /destroy/.test(d)) {
        T(out, 'trigger', `c.trigger({
    event: 'summoned', ${selfCond}
    description: 'When this card is Summoned: destroy up to 2 Spells/Traps on the field.',
    operation: async (g) => {
      const pool = g.cards({ player: 'both', location: ['spell', 'field'] });
      if (!pool.length) return;
      const ts = await g.selectCards({ from: pool, min: 1, max: 2, title: 'Destroy up to 2 Spells/Traps' });
      if (ts.length) g.destroy(ts);
    },
  });`, 'When this card is Summoned: destroy up to 2 Spells/Traps on the field.', true);
      } else if (/banish (?:up to )?1 card each from/.test(d) || /banish up to 1 card/.test(d)) {
        T(out, 'trigger', `c.trigger({
    event: 'summoned', ${selfCond}
    description: "When this card is Summoned: banish 1 card from the opponent's hand (random), 1 from their field and 1 from their GY.",
    operation: (g) => {
      const hand = g.hand(${OPPO});
      if (hand.length) g.banish(hand[g.random(hand.length)]);
      const f = g.monsters(${OPPO}).sort((a, b) => b.atk - a.atk)[0]; if (f) g.banish(f);
      const gy = g.grave(${OPPO}); if (gy.length) g.banish(gy[gy.length - 1]);
    },
  });`, 'When this card is Summoned: banish 1 card from the opponent\'s hand, field and GY.', true);
      } else if (/return (?:up to )?(\d+) cards? your opponent controls to the hand/.test(d) || /target up to (\d+) cards your opponent controls; return those targets to the hand/.test(d)) {
        T(out, 'trigger', `c.trigger({
    event: 'summoned', ${selfCond}
    description: 'When this card is Summoned: return up to 3 cards your opponent controls to the hand.',
    operation: async (g) => {
      const pool = g.cards({ player: ${OPPO}, location: ['monster', 'spell', 'field'] });
      if (!pool.length) return;
      const ts = await g.selectCards({ from: pool, min: 1, max: 3, title: 'Return up to 3 cards to the hand' });
      if (ts.length) g.toHand(ts);
    },
  });`, 'When this card is Summoned: return up to 3 cards your opponent controls to the hand.', true);
      } else if (/until the end of the next turn, neither player can target/.test(d) || /neither player can target dragon monsters/.test(d)) {
        T(out, 'trigger', `c.trigger({
    event: 'special_summoned', ${selfCond}
    description: 'When this card is Special Summoned: your Dragon monsters cannot be targeted until the end of the next turn.',
    operation: (g) => { for (const m of g.monsters(g.player).filter((h) => String(h.race || '').toLowerCase() === 'dragon')) { g.addProp(m, 'cannot_be_targeted', { duration: 'end_turn' }); } },
  });`, 'When this card is Special Summoned: your Dragons cannot be targeted (until end of turn approximation).', true);
      } else if (/target 1 ([\w-]+)(?:-type)? monster in your opponent'?s? (?:graveyard|gy); special summon/.test(d)) {
        const race = (/target 1 ([\w-]+)(?:-type)? monster in your opponent/.exec(d) || [])[1]?.replace(/-type$/, '').toLowerCase();
        T(out, 'trigger', `c.trigger({
    event: 'special_summoned', ${selfCond}
    description: 'When this card is Special Summoned: Special Summon 1 ${race || 'matching'} monster from your opponent\\'s GY to your field.',
    condition: (g) => g.freeMonsterZones(g.player) > 0 && g.grave(${OPPO}).some((h) => h.isMonster()),
    operation: async (g) => {
      const pool = g.grave(${OPPO}).filter((h) => h.isMonster()${race && race !== 'that' ? ` && String(h.race || '').toLowerCase() === ${esc(race)}` : ''});
      if (!pool.length) return;
      const ts = await g.selectCards({ from: pool, min: 1, max: 1, title: 'Special Summon from opponent\\'s GY' });
      if (ts.length) g.specialSummon(ts[0], { player: g.player });
    },
  });`, `When this card is Special Summoned: SS 1 ${race || 'matching'} monster from the opponent's GY.`, true);
      } else if (/special summon 1 .*from your opponent'?s? (?:graveyard|gy)/.test(d)) {
        T(out, 'trigger', `c.trigger({
    event: 'special_summoned', ${selfCond}
    description: "When this card is Special Summoned: Special Summon 1 matching monster from your opponent's GY.",
    condition: (g) => g.freeMonsterZones(g.player) > 0 && g.grave(${OPPO}).some((h) => h.isMonster()),
    operation: async (g) => {
      const pool = g.grave(${OPPO}).filter((h) => h.isMonster()${/zombie/.test(d) ? ` && String(h.race||'').toLowerCase() === 'zombie'` : ''});
      if (!pool.length) return;
      const ts = await g.selectCards({ from: pool, min: 1, max: 1, title: 'Special Summon from opponent\\'s GY' });
      if (ts.length) g.specialSummon(ts[0], { player: g.player });
    },
  });`, 'When this card is Special Summoned: Special Summon a matching monster from the opponent\'s GY to your field.', true);
      }
    }

    // ---- flip effects (extended)
    if (/^flip:/.test(d.trim()) && out.length === 0) {
      const body = d.replace(/^flip:/, '').trim();
      if ((/add (?:1|that ?(?:target|it)?) ?(?:trap|spell)/.test(body) && /(?:from|in) your (?:gy|graveyard)/.test(body)) || (/target 1 (trap|spell) in your (?:gy|graveyard)/.test(body) && /add that target to your hand/.test(body))) {
        const kindT = /trap/.test(body) ? 'h.isTrap()' : 'h.isSpell()';
        T(out, 'trigger', `c.trigger({
    event: 'flipped',
    description: 'FLIP: Add 1 matching card from your GY to your hand.',
    operation: async (g) => {
      const pool = g.grave(g.player).filter((h) => ${kindT});
      if (!pool.length) return;
      const ts = await g.selectCards({ from: pool, min: 1, max: 1, title: 'Add 1 card from your GY to your hand' });
      if (ts.length) g.toHand(ts);
    },
  });`, 'FLIP: Add 1 matching card from your GY to your hand.', false);
      } else if (/target up to 2 monsters on the field; return/.test(body) || /return up to 2 monsters/.test(body)) {
        T(out, 'trigger', `c.trigger({
    event: 'flipped',
    description: 'FLIP: Return up to 2 monsters on the field to the hand.',
    operation: async (g) => {
      const pool = g.monsters('both').filter((h) => h.uid !== ${SELF_UID});
      if (!pool.length) return;
      const ts = await g.selectCards({ from: pool, min: 1, max: 2, title: 'Return up to 2 monsters to the hand' });
      if (ts.length) g.toHand(ts);
    },
  });`, 'FLIP: Return up to 2 monsters on the field to the hand.', false);
      } else if (/special summon 1 .*from your deck/.test(body)) {
        const race = (/special summon 1 "([^"]+?)" monster/.exec(body) || [])[1]?.toLowerCase();
        const atkMax = n((body.match(/with (\d+) or less atk/) || [])[1]);
        T(out, 'trigger', `c.trigger({
    event: 'flipped',
    description: 'FLIP: Special Summon 1 matching monster from your Deck.',
    condition: (g) => g.freeMonsterZones(g.player) > 0,
    operation: async (g) => {
      const pool = g.deck(g.player).filter((h) => h.isMonster()${race ? ` && h.name.toLowerCase().includes(${esc(race)})` : ''}${atkMax ? ` && Number(h.baseAtk || 0) <= ${atkMax}` : ''});
      if (!pool.length) return;
      const ts = await g.selectCards({ from: pool, min: 1, max: 1, title: 'Special Summon 1 monster from your Deck' });
      if (ts.length) g.specialSummon(ts[0]);
    },
  });`, 'FLIP: Special Summon 1 matching monster from your Deck.', true);
      } else if (/both players discard as many cards as possible/.test(body) && /each player draws (\d+) cards?/.test(body)) {
        const cnt = n(body.match(/each player draws (\d+) cards?/)[1]);
        T(out, 'trigger', `c.trigger({
    event: 'flipped',
    description: 'FLIP: Both players discard their entire hands, then draw ${cnt} cards.',
    operation: (g) => {
      for (const p of [g.player, ${OPPO}]) {
        const hand = g.hand(p);
        if (hand.length) g.discard(hand, { reason: 'effect' });
        g.draw(p, ${cnt});
      }
    },
  });`, 'FLIP: both players discard their hands, then draw ${cnt}.', false);
      } else if (/destroy 1 card on the field/.test(body) && /send the top (\d+) cards of your deck/.test(body)) {
        T(out, 'trigger', `c.trigger({
    event: 'flipped',
    description: 'FLIP: Destroy 1 card on the field, then send the top 3 cards of your Deck to the GY.',
    operation: async (g) => {
      const pool = g.cards({ player: 'both', location: ['monster', 'spell', 'field'] }).filter((h) => h.uid !== ${SELF_UID});
      if (pool.length) { const ts = await g.selectCards({ from: pool, min: 1, max: 1, title: 'Destroy 1 card on the field' }); if (ts.length) g.destroy(ts); }
      g.mill(g.player, 3);
    },
  });`, 'FLIP: Destroy 1 card on the field, then mill 3.', false);
      }
    }

    // ---- Xyz "detach N material" OPT effects
    if (out.length === 0 && /detach (?:1|2|3) (?:xyz )?material/.test(d) && /(then target|; target|target 1|negate|destroy|banish|return|change|shuffle|attach|take control|draw|special summon|attach it)/.test(d) && isMonster) {
      const k = /detach 2/.test(d) ? 2 : /detach 3/.test(d) ? 3 : 1;
      if (/attach it to this card/.test(d) || /attach it as material/.test(d)) {
        T(out, 'ignition', `c.ignition({
    description: 'Detach ${k} material(s): target 1 Special Summoned opponent monster in Attack Position; attach it to this card as material.',
    condition: (g) => ((g.card && g.card.raw && g.card.raw.materials) || []).length >= ${k} && g.monsters(${OPPO}).filter((h) => h.inAttackPosition() && h.raw.summonedTurn !== undefined).length > 0,
    limit: { count: 1 },
    operation: async (g) => {
      ${detachCode(k)}
      const pool = g.monsters(${OPPO}).filter((h) => h.inAttackPosition());
      if (!pool.length) return;
      const ts = await g.selectCards({ from: pool, min: 1, max: 1, title: 'Attach 1 opponent monster as material' });
      if (!ts.length) return;
      g.sendToGrave(ts[0]);
      g.card.raw.materials = [...(g.card.raw.materials || []), ts[0].raw.instanceId];
      g.log(ts[0].name + ' was attached as material.');
    },
  });`, `Detach ${k} material(s): attach 1 opponent Attack Position monster to this card as material.`, true);
      } else if (/take control of that monster/.test(d)) {
        T(out, 'ignition', `c.ignition({
    description: 'Detach ${k} material(s): target 1 opponent monster; it cannot attack or change its battle position until the end of the turn (control-change approximation).',
    condition: (g) => ((g.card && g.card.raw && g.card.raw.materials) || []).length >= ${k} && g.monsters(${OPPO}).length > 0,
    limit: { count: 1 },
    operation: async (g) => {
      ${detachCode(k)}
      const pool = g.monsters(${OPPO});
      if (!pool.length) return;
      const ts = await g.selectCards({ from: pool, min: 1, max: 1, title: 'Target 1 opponent monster' });
      if (ts.length) { g.addProp(ts[0], 'cannot_attack', { duration: 'end_turn' }); g.addProp(ts[0], 'cannot_change_position', { duration: 'end_turn' }); g.log('Control change is approximated: the monster cannot attack or change position this turn.'); }
    },
  });`, `Detach ${k} material(s): take control of 1 opponent monster until the End Phase (approximated as cannot attack/position).`, true);
      } else if (/shuffle (?:it|that card|the target) into the deck/.test(d)) {
        T(out, 'ignition', `c.ignition({
    description: 'Detach ${k} material(s): target 1 card on the field; shuffle it into the Deck.',
    condition: (g) => ((g.card && g.card.raw && g.card.raw.materials) || []).length >= ${k},
    limit: { count: 1 },
    operation: async (g) => {
      ${detachCode(k)}
      const pool = g.cards({ player: 'both', location: ['monster', 'spell', 'field'] }).filter((h) => h.uid !== ${SELF_UID});
      if (!pool.length) return;
      const ts = await g.selectCards({ from: pool, min: 1, max: 1, title: 'Shuffle 1 card into the Deck' });
      if (ts.length) g.toDeck(ts, { position: 'shuffle' });
    },
  });`, `Detach ${k} material(s): shuffle 1 card on the field into the Deck.`, true);
      } else if (/halve (?:its|the) atk|its atk becomes half/.test(d)) {
        T(out, 'ignition', `c.ignition({
    description: 'Detach ${k} material(s): target 1 face-up opponent monster; its ATK becomes half (this card gains the difference).',
    condition: (g) => ((g.card && g.card.raw && g.card.raw.materials) || []).length >= ${k} && g.monsters(${OPPO}).filter((h) => !h.raw.faceDown).length > 0,
    limit: { count: 1 },
    operation: async (g) => {
      ${detachCode(k)}
      const pool = g.monsters(${OPPO}).filter((h) => !h.raw.faceDown);
      if (!pool.length) return;
      const ts = await g.selectCards({ from: pool, min: 1, max: 1, title: 'Halve 1 monster\\'s ATK' });
      if (!ts.length) return;
      const half = Math.floor(ts[0].atk / 2);
      g.modifyStat(ts[0], { setAtk: half }, { duration: 'end_turn' });
      g.modifyStat(g.card, { atk: half }, { duration: 'end_turn' });
    },
  });`, `Detach ${k} material(s): halve 1 opponent monster's ATK; this card gains that lost ATK.`, true);
      } else if (/banish (?:\d+|all) .*from your opponent'?s? (?:graveyard|gy)|banish all .*in your opponent'?s? gy/.test(d)) {
        T(out, 'quick', `c.quick({
    description: 'Detach 1 material: banish monsters from the opponent\\'s GY.',
    condition: (g) => ((g.card && g.card.raw && g.card.raw.materials) || []).length >= 1 && g.grave(${OPPO}).length > 0,
    limit: { count: 1 },
    operation: async (g) => {
      ${detachCode(1)}
      const pool = g.grave(${OPPO}).filter((h) => h.isMonster());
      if (!pool.length) return;
      const ts = await g.selectCards({ from: pool, min: 1, max: pool.length, title: 'Banish monsters from the opponent\\'s GY' });
      if (ts.length) g.banish(ts);
    },
  });`, 'Detach 1 material (Quick Effect): banish monsters from the opponent\'s GY.', true);
      } else if (/negate (?:the attack|an attack)/.test(d) || /negate the attack/.test(d)) {
        T(out, 'trigger', `c.trigger({
    event: 'attack_declared', speed: 2,
    description: 'When a monster declares an attack: detach 1 material; negate the attack.',
    condition: (g) => ((g.card && g.card.raw && g.card.raw.materials) || []).length >= 1 && g.eventCard && g.eventCard.controller !== g.player,
    operation: (g) => { ${detachCode(1)} g.negateAttack(); },
  });`, 'When a monster declares an attack (while it has material): detach 1 material and negate the attack.', true);
      } else if (/special summon 1 .*from your deck/.test(d)) {
        T(out, 'ignition', `c.ignition({
    description: 'Detach 1 material (during your Standby Phase approximation): Special Summon 1 matching monster from your Deck.',
    condition: (g) => ((g.card && g.card.raw && g.card.raw.materials) || []).length >= 1 && g.freeMonsterZones(g.player) > 0,
    limit: { count: 1 },
    operation: async (g) => {
      ${detachCode(1)}
      const pool = g.deck(g.player).filter((h) => h.isMonster()${/frog|aqua/.test(d) ? ` && String(h.race || '').toLowerCase() === 'aqua'` : ''});
      if (!pool.length) return;
      const ts = await g.selectCards({ from: pool, min: 1, max: 1, title: 'Special Summon 1 monster from your Deck' });
      if (ts.length) g.specialSummon(ts[0], { position: 'defense' });
    },
  });`, 'Detach 1 material: Special Summon 1 matching monster from your Deck.', true);
      } else if (/destroy all other cards on the field/.test(d)) {
        T(out, 'ignition', `c.ignition({
    description: 'Detach 3 materials: destroy all other cards on the field.',
    condition: (g) => ((g.card && g.card.raw && g.card.raw.materials) || []).length >= 3,
    limit: { count: 1 },
    operation: (g) => {
      ${detachCode(3)}
      g.destroy(g.cards({ player: 'both', location: ['monster', 'spell', 'field'] }).filter((h) => h.uid !== ${SELF_UID}));
    },
  });`, 'Detach 3 materials: destroy all other cards on the field.', true);
      } else if (/change (?:it|that target) to face-down defense|change it to face-down Defense Position/.test(d)) {
        T(out, 'ignition', `c.ignition({
    description: 'Detach 1 material: target 1 face-up monster on the field; change it to face-down Defense Position.',
    condition: (g) => ((g.card && g.card.raw && g.card.raw.materials) || []).length >= 1,
    limit: { count: 1 },
    operation: async (g) => {
      ${detachCode(1)}
      const pool = g.monsters('both').filter((h) => !h.raw.faceDown && h.uid !== ${SELF_UID});
      if (!pool.length) return;
      const ts = await g.selectCards({ from: pool, min: 1, max: 1, title: 'Change 1 monster to face-down Defense' });
      if (ts.length) g.changePosition(ts[0], 'facedown');
    },
  });`, 'Detach 1 material: change 1 face-up monster to face-down Defense Position.', true);
      }
    }

    // ---- negate monster-effect activation quick effects on extra deck bosses
    if (out.length === 0 && /when (?:a monster|another monster)'s effect is activated.*negate/.test(d) && isMonster) {
      const destroyIt = /destroy that monster|and if you do, destroy/.test(d);
      T(out, 'quick', `c.quick({
    description: 'When a monster effect is activated: negate the activation${destroyIt ? ' and destroy that monster' : ''}.',
    condition: (g) => !!g.chainLink && g.chainLink.player !== g.player && g.chainLink.card.isMonster(),
    operation: (g) => { g.negate(g.chainLink, { destroy: ${destroyIt} }); },
  });`, 'When a monster effect is activated: negate it.', true);
    }
    if (out.length === 0 && /when a card or effect is activated that would destroy a card|would destroy a card\(s\) on the field/.test(d) && /tribute this card/.test(d) && isMonster) {
      T(out, 'quick', `c.quick({
    description: 'When a card/effect that would destroy a card(s) on the field is activated: Tribute this card; negate the activation and destroy that card.',
    condition: (g) => !!g.chainLink && g.chainLink.player !== g.player && String(g.chainLink.effect.description || '').toLowerCase().includes('destroy'),
    cost: (g) => { g.sendToGrave(g.card, { reason: 'cost' }); },
    operation: (g) => { g.negate(g.chainLink, { destroy: true }); },
  });`, 'Tribute this card: negate an effect that would destroy card(s) on the field.', true);
    }
    if (out.length === 0 && /when a spell card is activated.*negate/.test(d) && /send the top (\d+) cards of your deck/.test(d) && isMonster) {
      const millN = n(d.match(/send the top (\d+) cards of your deck/)[1]);
      T(out, 'quick', `c.quick({
    description: 'When a Spell Card is activated: send the top ${millN} cards of your Deck to the GY; negate the activation and destroy it.',
    condition: (g) => !!g.chainLink && g.chainLink.player !== g.player && g.chainLink.card.isSpell(),
    cost: (g) => { g.mill(g.player, ${millN}); },
    operation: (g) => { g.negate(g.chainLink, { destroy: true }); },
  });`, `When a Spell is activated: mill ${millN}, negate it.`, true);
    }

    // ---- "You can Special Summon this card (from your hand)" self-summon family
    if (out.length === 0 && /special summon(?:ed)? ?(?:this card |it )?\(from your hand\)/.test(d)) {
      const condBits = [];
      let costCode = '';
      if (/by tributing (\d+) monster/.test(d)) {
        const k = n(d.match(/by tributing (\d+) monster/)[1]);
        const atkMin = d.match(/with (\d+) or more atk/);
        costCode = `
      const pool = g.monsters(g.player).filter((h) => !h.raw.faceDown${atkMin ? ` && h.atk >= ${n(atkMin[1])}` : ''});
      if (pool.length < ${k}) return false;
      const ts = await g.selectCards({ from: pool, min: ${k}, max: ${k}, title: 'Tribute ${k} monster(s)' });
      if (ts.length < ${k}) return false;
      for (const t of ts) g.sendToGrave(t, { reason: 'tribute' });`;
        condBits.push(`g.monsters(g.player).filter((h) => !h.raw.faceDown${atkMin ? ` && h.atk >= ${n(atkMin[1])}` : ''}).length >= ${k}`);
      } else if (/by sending 1 card from your hand or field/.test(d)) {
        costCode = `
      const pool = [...g.hand(g.player), ...g.cards({ player: g.player, location: ['monster', 'spell'] })];
      if (!pool.length) return false;
      const ts = await g.selectCards({ from: pool, min: 1, max: 1, title: 'Send 1 card from your hand or field to the GY' });
      if (!ts.length) return false;
      g.sendToGrave(ts[0], { reason: 'cost' });`;
        condBits.push(`(g.hand(g.player).length + g.cards({ player: g.player, location: ['monster','spell'] }).length) > 0`);
      } else if (/by sending 1 monster from your hand/.test(d)) {
        costCode = `
      const pool = g.hand(g.player).filter((h) => h.isMonster() && h.uid !== g.card?.uid);
      if (!pool.length) return false;
      g.sendToGrave(pool[0], { reason: 'cost' });`;
        condBits.push(`g.hand(g.player).filter((h) => h.isMonster()).length > 0`);
      } else if (/by banishing 1 face-up (.+) monster you control/.test(d)) {
        const race = d.match(/by banishing 1 face-up ([\w ]+?) monster you control/)[1].trim();
        costCode = `
      const pool = g.monsters(g.player).filter((h) => !h.raw.faceDown && String(h.race || '').toLowerCase() === ${esc(race.toLowerCase())} && h.uid !== g.card?.uid);
      if (!pool.length) return false;
      g.banish(pool[0], { reason: 'cost' });`;
        condBits.push(`g.monsters(g.player).some((h) => !h.raw.faceDown && String(h.race || '').toLowerCase() === ${esc(race.toLowerCase())})`);
      } else if (/to your opponent's (?:side|field) of the field by tributing (\d+) monster/.test(d) || /to your opponent'?s side of the field by tributing 1 monster/.test(d)) {
        costCode = `
      const pool = g.monsters(${OPPO}).filter((h) => !h.raw.faceDown);
      if (pool.length < 1) return false;
      const ts = await g.selectCards({ from: pool, min: 1, max: ${/tributing 2/.test(d) ? 2 : 1}, title: 'Tribute opponent monster(s)' });
      if (!ts.length) return false;
      for (const t of ts) g.sendToGrave(t, { reason: 'tribute' });`;
        condBits.push(`g.monsters(${OPPO}).filter((h) => !h.raw.faceDown).length >= 1`);
      } else if (/if your opponent controls more monsters than you do/.test(d)) {
        condBits.push(`g.monsters(${OPPO}).length > g.monsters(g.player).length`);
      } else if (/if you control no cards/.test(d)) {
        condBits.push(`g.cards({ player: g.player, location: ['monster', 'spell', 'field'] }).length === 0`);
      }
      const toOpp = /to your opponent'?s (?:side|field)/.test(d);
      T(out, 'ignition', `c.ignition({
    range: ['hand'],
    description: ${esc(card.desc.split('\n')[0])},
    ${condBits.length ? `condition: (g) => g.freeMonsterZones(${toOpp ? OPPO : 'g.player'}) > 0 && (${condBits.join(' && ')}),` : `condition: (g) => g.freeMonsterZones(g.player) > 0,`}
    ${costCode ? `cost: async (g) => {${costCode}},` : ''}
    operation: (g) => { g.specialSummon(g.card${toOpp ? `, { player: ${OPPO}, position: 'attack' }` : /defense position/.test(d) ? `, { position: 'defense' }` : ''}); }${toOpp ? `,` : ''}
  }${toOpp ? `);` : `);`}`, card.desc.split('\n')[0], true);
    }

    // ---- banish-self-from-GY revive family
    if (out.length === 0 && /you can banish this card from your gy/.test(d) && /special summon/.test(d)) {
      const kw = /special summon 1 (?:1 )?"([^"]+)"/.exec(d)?.[1]?.toLowerCase() || (/(special summon (?:1|that) (?:\w+ ?){1,2}monster)/.exec(d)?.[1] || '');
      const race = /zombie/.test(d) ? 'zombie' : /fiend/.test(d) ? 'fiend' : null;
      const targetSelf = /special summon this card/.test(d);
      if (targetSelf) {
        T(out, 'ignition', `c.ignition({
    range: ['grave'],
    description: 'Banish this card from your GY: Special Summon 1 copy of it from your Deck.',
    condition: (g) => g.deck(g.player).some((h) => h.isMonster() && h.name.toLowerCase().includes(${esc(String(card.name).toLowerCase())})) && g.freeMonsterZones(g.player) > 0,
    cost: (g) => { g.banish(g.card, { reason: 'cost' }); },
    operation: async (g) => {
      const pool = g.deck(g.player).filter((h) => h.isMonster() && h.name.toLowerCase().includes(${esc(String(card.name).toLowerCase())}));
      if (!pool.length) return;
      const ts = await g.selectCards({ from: pool, min: 1, max: 1, title: 'Special Summon 1 copy from your Deck' });
      if (ts.length) g.specialSummon(ts[0]);
    },
  });`, 'Banish this card from your GY: Special Summon a copy from your Deck.', true);
      } else {
        T(out, 'ignition', `c.ignition({
    range: ['grave'],
    description: 'Banish this card from your GY: Special Summon 1 ${race || kw || 'matching'} monster from your GY.',
    condition: (g) => g.grave(g.player).some((h) => h.isMonster() && h.uid !== g.card?.uid${race ? ` && String(h.race || '').toLowerCase() === ${esc(race)}` : kw ? ` && h.name.toLowerCase().includes(${esc(kw)})` : ''}) && g.freeMonsterZones(g.player) > 0,
    cost: (g) => { g.banish(g.card, { reason: 'cost' }); },
    operation: async (g) => {
      const pool = g.grave(g.player).filter((h) => h.isMonster() && h.uid !== g.card?.uid${race ? ` && String(h.race || '').toLowerCase() === ${esc(race)}` : kw ? ` && h.name.toLowerCase().includes(${esc(kw)})` : ''});
      if (!pool.length) return;
      const ts = await g.selectCards({ from: pool, min: 1, max: 1, title: 'Special Summon 1 monster from your GY' });
      if (ts.length) g.specialSummon(ts[0]);
    },
  });`, 'Banish this card from your GY: Special Summon a matching monster from your GY.', true);
      }
    }

    // ---- standby phase self-revive (Treeborn Frog)
    if (out.length === 0 && /once per turn, during your standby phase, if this card is in your (?:gy|graveyard)/.test(d)) {
      T(out, 'trigger', `c.trigger({
    event: 'phase_start', range: ['grave'],
    description: 'Once per turn, during your Standby Phase (if you control no monsters): Special Summon this card from your GY.',
    condition: (g) => g.event.phase === 'standby' && g.event.player === g.player && g.card?.location === 'grave' && g.monsters(g.player).length === 0 && g.freeMonsterZones(g.player) > 0,
    limit: { count: 1 },
    operation: (g) => { g.specialSummon(g.card, { position: 'attack' }); },
  });`, 'During your Standby Phase (if you control no monsters): Special Summon this card from your GY.', true);
    }

    // ---- battle-death recruiter (Shining Angel / Mother Grizzly)
    if (out.length === 0 && /when this card is destroyed by battle and sent to the (?:graveyard|gy)/.test(d) && /special summon 1 /.test(d)) {
      const attr = d.match(/special summon 1 (LIGHT|DARK|WATER|FIRE|EARTH|WIND|DIVINE) monster/i)?.[1]?.toLowerCase();
      const race = d.match(/special summon 1 (?:\w+ ){0,2}(water|fire|light|dark|earth|wind|zombie|fiend|beast|dragon|warrior|machine|spellcaster|sea serpent|dinosaur|plant|reptile|aqua) monster/i)?.[1]?.toLowerCase();
      const atkMax = n((d.match(/with (\d+) or less atk/) || [])[1]);
      const q = { type: 'monster', attribute: attr, race: race && !['water', 'fire', 'light', 'dark', 'earth', 'wind'].includes(race) ? race : undefined, atkMax: atkMax || undefined };
      T(out, 'trigger', `c.trigger({
    event: 'battle_destroyed',
    description: 'When this card is destroyed by battle: Special Summon 1 matching monster from your Deck.',
    condition: (g) => g.eventCard && g.eventCard.uid === ${SELF_UID} && g.freeMonsterZones(g.player) > 0 && !!(${pick(q, 'deck')}),
    operation: async (g) => {
      const pool = g.deck(g.player).filter(${qualFilter(q) || '(h) => h.isMonster()'});
      if (!pool.length) return;
      const ts = await g.selectCards({ from: pool, min: 1, max: 1, title: 'Special Summon 1 monster from your Deck' });
      if (ts.length) g.specialSummon(ts[0], { position: 'attack' });
    },
  });`, 'When this card is destroyed by battle: Special Summon 1 matching monster from your Deck.', true);
    }

    // ---- battle banish (D.D. Warrior Lady / Kycoo)
    if (out.length === 0 && /after damage calculation, when this card battles an opponent's monster/.test(d)) {
      T(out, 'trigger', `c.trigger({
    event: 'battle_end',
    description: 'After damage calculation, when this card battles an opponent monster: banish both.',
    condition: (g) => g.attack && g.attack.attacker && (g.attack.attacker.uid === ${SELF_UID} || g.attack.target?.uid === ${SELF_UID}),
    operation: (g) => {
      if (!g.attack) return;
      const other = g.attack.attacker.uid === ${SELF_UID} ? g.attack.target : g.attack.attacker;
      if (other) g.banish(other);
      if (g.card) g.banish(g.card);
    },
  });`, 'After damage calculation, when this card battles an opponent monster: banish both.', true);
    }

    // ---- OPT ignition removal (destroy / banish targets) for main-deck bosses
    if (out.length === 0 && isMonster && /(you can (?:activate 1 of these effects|target)|once per turn:)/.test(d)) {
      const destroy = /destroy (?:that target|the target|1 (?:card|monster)|it)/.test(d);
      const banish = /banish (?:that target|that monster|1 (?:card|monster)|it)/.test(d);
      const banishCost = /you can banish (?:1 )?(dark|light|plant|fiend|zombie|machine) monster from your gy/.exec(d);
      if (banishCost && (destroy || banish)) {
        const race = banishCost[1];
        T(out, 'ignition', `c.ignition({
    description: 'Banish 1 ${race} monster from your GY: ${destroy ? 'destroy' : 'banish'} 1 face-up monster your opponent controls (auto-target: highest ATK).',
    condition: (g) => g.grave(g.player).some((h) => h.isMonster() && String(h.attribute || '').toLowerCase() === ${esc(race)} || String(h.race || '').toLowerCase() === ${esc(race)}),
    limit: { count: 1 },
    cost: (g) => {
      const pool = g.grave(g.player).filter((h) => h.isMonster() && (String(h.attribute || '').toLowerCase() === ${esc(race)} || String(h.race || '').toLowerCase() === ${esc(race)}));
      if (!pool.length) return false;
      g.banish(pool[0], { reason: 'cost' });
    },
    operation: (g) => { const t = ${STRONGEST_OPP}; if (t) g.${destroy ? 'destroy' : 'banish'}(t); },
  });`, `Banish 1 ${race} monster from your GY: ${destroy ? 'destroy' : 'banish'} 1 face-up opponent monster.`, true);
      }
    }

    // ---- Fire Formation Tenki-like "when activated: add X; all X gain"
    if (out.length === 0 && isSpell && /when this card is activated: you can add/.test(d)) {
      const kw = nameKeywords(d, 'add 1', 'from your deck');
      const filter = qualFilter({ names: kw.length ? kw : null }) || '(h) => true';
      const label = kw.length ? kw.join(' ') : 'matching';
      T(out, 'activate', `c.activate({
    description: 'When this card is activated: add 1 ${label} monster from your Deck to your hand.${/all .*monsters you control gains? \d+ atk/.test(d) ? ` Then, all matching monsters you control gain ${n((d.match(/gains? (\d+) atk/) || [])[1])} ATK.` : ''}',
    condition: (g) => g.deck(g.player).some(${filter}),
    operation: async (g) => {
      const pool = g.deck(g.player).filter(${filter});
      if (!pool.length) return;
      const ts = await g.selectCards({ from: pool, min: 1, max: 1, title: 'Add 1 ${label} card to your hand' });
      if (ts.length) { g.toHand(ts); g.shuffle(g.player); }
    },
  });`, 'When this card is activated: add 1 matching card from your Deck to your hand.', true);
      const boost = d.match(/all ([\w- ']+?) monsters you control gains? (\d+) atk/);
      if (boost) {
        T(out, 'continuous', `c.continuous({
    range: ['spell'], stat: { atk: ${n(boost[2])} },
    appliesTo: (g, t) => g.monsters(g.player).some((h) => h.uid === t.uid) && String(t.race || '').toLowerCase() === ${esc(boost[1].trim().toLowerCase())},
    description: 'All ${boost[1].trim()} monsters you control gain ${n(boost[2])} ATK.',
  });`, `All ${boost[1].trim()} monsters you control gain ${n(boost[2])} ATK.`, true);
      }
    }

// ---- material-only / summon-condition cards (no activated effects) ----
    if (out.length === 0 && isMonster && !/you can|when |if |gains|cannot |negate|destroy|banish|draw \d|inflict|special summon|flip:|detach/.test(d)) {
      T(out, 'continuous', `c.continuous({ props: [], description: ${esc(card.desc)} });`, 'Printed text only (summon-condition card; no activated effects).', true);
    }

    // ---- Exodia win condition ----
    if (out.length === 0 && /right leg of the forbidden one/.test(d)) {
      T(out, 'trigger', `c.trigger({
    event: 'added_to_hand', mandatory: true,
    description: 'If you have all 5 pieces of Exodia in your hand: you win the duel instantly.',
    condition: (g) => {
      if (!(g.eventCard && g.eventCard.uid === ${SELF_UID})) return false;
      const parts = ['right leg', 'left leg', 'right arm', 'left arm', 'forbidden one'];
      const hand = g.hand(g.player).map((h) => h.name.toLowerCase());
      return parts.every((p) => hand.some((nm) => nm.includes(p)));
    },
    operation: (g) => { g.log('EXODIA - OBLITERATE! Instant win.'); g.damage(${OPPO}, Math.max(1, g.lp(${OPPO}))); },
  });`, 'If you have all 5 pieces in your hand: you win instantly.', false);
    }

    // ---- tribute-self removal (Exiled Force) ----
    if (out.length === 0 && /you can tribute this card to target 1 monster/.test(d)) {
      T(out, 'ignition', `c.ignition({
    description: 'Tribute this card: destroy 1 monster on the field.',
    condition: (g) => g.monsters('both').filter((h) => h.uid !== ${SELF_UID}).length > 0,
    limit: { count: 1 },
    cost: (g) => { g.sendToGrave(g.card, { reason: 'tribute' }); },
    operation: async (g) => {
      const pool = g.monsters('both').filter((h) => !h.raw.faceDown);
      if (!pool.length) return;
      const ts = await g.selectCards({ from: pool, min: 1, max: 1, title: 'Destroy 1 monster' });
      if (ts.length) g.destroy(ts);
    },
  });`, 'Tribute this card: destroy 1 monster on the field.', true);
    }

    // ---- tribute-self -> SS from deck (Rescue Cat / Lonefire) ----
    if (out.length === 0 && /you can (?:send this card to the gy|tribute (?:1 face-up )?[\w-]* ?monster); special summon \d+/.test(d) || (out.length === 0 && /once per turn: you can tribute 1 face-up plant monster; special summon 1 plant monster from your deck/.test(d))) {
      const race = (/special summon (?:\d+|1) (level \d+ or lower )?([\w-]+) monsters? from your deck/.exec(d) || [])[2]?.toLowerCase();
      const lvMax = n((d.match(/level (\d+) or lower/) || [])[1]);
      const cnt = /special summon 2/.test(d) ? 2 : 1;
      T(out, 'ignition', `c.ignition({
    description: 'Send/Tribute this card: Special Summon ${cnt} matching monster(s) from your Deck.',
    condition: (g) => g.freeMonsterZones(g.player) >= ${cnt} && g.deck(g.player).some((h) => h.isMonster()${race ? ` && String(h.race || '').toLowerCase() === ${esc(race)}` : ''}),
    limit: { count: 1 },
    cost: (g) => { g.sendToGrave(g.card, { reason: 'cost' }); },
    operation: async (g) => {
      const pool = g.deck(g.player).filter((h) => h.isMonster()${race ? ` && String(h.race || '').toLowerCase() === ${esc(race)}` : ''}${lvMax ? ` && Number(h.level || 0) <= ${lvMax}` : ''});
      if (pool.length < ${cnt}) return;
      const ts = await g.selectCards({ from: pool, min: ${cnt}, max: ${cnt}, title: 'Special Summon ${cnt} monster(s) from Deck' });
      for (const t of ts) g.specialSummon(t, { position: 'defense' });
    },
  });`, `Send/Tribute this card: Special Summon ${cnt} matching monster(s) from your Deck.`, true);
    }

    // ---- mill N gain per card (Card Trooper / Dante-like) ----
    if (out.length === 0 && /send (?:that many )?cards? from the top of your deck to the gy; this card gains (\d+) atk for each/.test(d)) {
      const per = n(d.match(/this card gains (\d+) atk for each/)[1]);
      T(out, 'ignition', `c.ignition({
    description: 'Send up to 3 cards from the top of your Deck to the GY; this card gains ${per} ATK for each (end of turn).',
    condition: (g) => g.deckCount(g.player) > 0,
    limit: { count: 1 },
    operation: async (g) => {
      const opt = await g.selectOption(g.player, ['Send 1', 'Send 2', 'Send 3']);
      const k = Math.min(opt + 1, g.deckCount(g.player));
      g.mill(g.player, k);
      g.modifyStat(g.card, { atk: ${per} * k }, { duration: 'end_turn' });
    },
  });`, `Send up to 3 cards from your Deck to the GY; gain ${per} ATK for each.`, true);
    }

    // ---- coin flip destroy (Barrel Dragon / Time Wizard) ----
    if (out.length === 0 && /toss a coin/.test(d)) {
      if (/destroy all monsters your opponent controls/.test(d)) {
        T(out, 'ignition', `c.ignition({
    description: 'Once per turn: toss a coin and call it. Right: destroy all opponent monsters. Wrong: this card is destroyed and you take 5000 damage (approximation).',
    limit: { count: 1 },
    operation: (g) => {
      if (g.random(2) === 0) { g.log('Coin call is right!'); g.destroy(g.monsters(${OPPO})); }
      else { g.log('Coin call is wrong!'); g.destroy(g.card); g.damage(g.player, 5000); }
    },
  });`, 'Coin flip: destroy all opponent monsters or destroy this card and take 5000 damage.', true);
      } else {
        T(out, 'ignition', `c.ignition({
    description: 'Once per turn: target 1 opponent monster; toss 3 coins, destroy it on 2+ heads.',
    condition: (g) => g.monsters(${OPPO}).length > 0,
    limit: { count: 1 },
    operation: async (g) => {
      const pool = g.monsters(${OPPO});
      if (!pool.length) return;
      const ts = await g.selectCards({ from: pool, min: 1, max: 1, title: 'Target 1 opponent monster' });
      if (!ts.length) return;
      const heads = [g.random(2), g.random(2), g.random(2)].filter((x) => x === 0).length;
      g.log('Coins: ' + heads + ' heads');
      if (heads >= 2) g.destroy(ts[0]); else g.log('The monster survived.');
    },
  });`, 'Coin flip x3: destroy 1 opponent monster on 2+ heads.', true);
      }
    }

    // ---- Gorz: take damage -> SS from hand ----
    if (out.length === 0 && /when you take damage from a card in your opponent's possession/.test(d)) {
      T(out, 'trigger', `c.trigger({
    event: 'damage_dealt', range: ['hand'], speed: 2,
    description: 'When you take damage (and control no cards): Special Summon this card from your hand.',
    condition: (g) => g.event.player === g.player && g.cards({ player: g.player, location: ['monster', 'spell', 'field'] }).length === 0 && g.freeMonsterZones(g.player) > 0,
    operation: (g) => { g.specialSummon(g.card); },
  });`, 'When you take damage while controlling no cards: Special Summon this card from your hand.', true);
    }

    // ---- Nibiru ----
    if (out.length === 0 && /tribute as many face-up monsters on the field as possible/.test(d)) {
      T(out, 'quick', `c.quick({
    range: ['hand'],
    description: 'If the opponent Normal/Special Summoned 5+ monsters this turn (approximated: they control 5+ face-up monsters): Tribute all face-up monsters, Special Summon this card to their field and inflict 100 damage per Tribute.',
    condition: (g) => g.monsters(${OPPO}).filter((h) => !h.raw.faceDown).length >= 5 && g.freeMonsterZones(${OPPO}) > 0,
    cost: (g) => {},
    operation: (g) => {
      const all = g.monsters('both').filter((h) => !h.raw.faceDown && h.uid !== g.card?.uid);
      const cnt = all.length;
      for (const m of all) g.sendToGrave(m, { reason: 'tribute' });
      if (g.freeMonsterZones(${OPPO}) > 0) g.specialSummon(g.card, { player: ${OPPO}, position: 'attack' });
      if (cnt) g.damage(${OPPO}, cnt * 100);
    },
  });`, 'Tribute all face-up monsters, SS this card on their field, inflict 100 per Tribute.', true);
    }

    // ---- Battle Fader: direct attack ----
    if (out.length === 0 && /when an opponent's monster declares a direct attack/.test(d)) {
      T(out, 'trigger', `c.trigger({
    event: 'attack_declared', range: ['hand'], speed: 2,
    description: 'When an opponent monster declares a direct attack: Special Summon this card from your hand, then stop further attacks.',
    condition: (g) => (!g.attack || !g.attack.target) && g.freeMonsterZones(g.player) > 0,
    operation: (g) => {
      g.specialSummon(g.card);
      for (const m of g.monsters(${OPPO})) g.addProp(m, 'cannot_attack', { duration: 'end_turn' });
      g.log('Battle Phase ended (approximation).');
    },
  });`, 'When an opponent monster declares a direct attack: SS this card and stop further attacks.', true);
    }

    // ---- Kalut: quick ATK boost from hand ----
    if (out.length === 0 && /you can send this card from your hand to the (?:graveyard|gy); (?:a |that )?[\w" -]*monster (?:you control )?gains (\d+) atk/.test(d)) {
      const amt = n(d.match(/gains (\d+) atk/)[1]);
      T(out, 'quick', `c.quick({
    range: ['hand'],
    description: 'Send this card from your hand to the GY: 1 matching monster you control gains ${amt} ATK until the end of this turn.',
    condition: (g) => g.monsters(g.player).length > 0,
    cost: (g) => { g.sendToGrave(g.card, { reason: 'cost' }); },
    operation: async (g) => {
      const pool = g.monsters(g.player).filter((h) => !h.raw.faceDown);
      if (!pool.length) return;
      const ts = await g.selectCards({ from: pool, min: 1, max: 1, title: 'Boost 1 monster' });
      if (ts.length) g.modifyStat(ts[0], { atk: ${amt} }, { duration: 'end_turn' });
    },
  });`, `Send this card from hand to GY: 1 monster you control gains ${amt} ATK.`, true);
    }

    // ---- conditional self-boost (Blade Knight) ----
    if (out.length === 0 && /gains (\d+) atk while you have (\d+) or less cards in your hand/.test(d)) {
      const amt = n(d.match(/gains (\d+) atk/)[1]);
      const max = n(d.match(/while you have (\d+) or less cards/)[1]);
      T(out, 'continuous', `c.continuous({ stat: { atk: (g) => (g.hand(g.player).length <= ${max} ? ${amt} : 0) }, appliesTo: (g, t) => t.uid === ${SELF_UID}, description: 'Gains ${amt} ATK while you have ${max} or less cards in your hand.' });`,
        `Gains ${amt} ATK while you have ${max} or less cards in your hand.`, false);
    }

    // ---- self-boost on special summon (Junk Warrior) ----
    if (out.length === 0 && /it gains atk equal to the total atk of all/.test(d)) {
      const lvMax = n((d.match(/level (\d+) or lower/) || [])[1]);
      T(out, 'trigger', `c.trigger({
    event: 'special_summoned',
    description: 'If this card is Special Summoned: it gains ATK equal to the total ATK of all matching monsters you control.',
    condition: (g) => g.eventCard && g.eventCard.uid === ${SELF_UID},
    operation: (g) => {
      const total = g.monsters(g.player).filter((h) => h.uid !== ${SELF_UID}${lvMax ? ` && Number(h.level || 0) <= ${lvMax}` : ''}).reduce((s, h) => s + Number(h.atk || 0), 0);
      if (total) g.modifyStat(g.card, { atk: total }, { duration: 'permanent' });
    },
  });`, 'Gains ATK equal to the total ATK of matching monsters you control.', true);
    }

    // ---- Spell Counter approximation (Breaker) ----
    if (out.length === 0 && /place 1 spell counter on it/.test(d) && /remove 1 spell counter/.test(d)) {
      T(out, 'ignition', `c.ignition({
    description: 'Remove 1 Spell Counter (placed when Normal Summoned): destroy 1 Spell/Trap your opponent controls.',
    condition: (g) => g.card && g.card.onField && g.spellTraps(${OPPO}).length > 0,
    limit: { count: 1, per: 'duel' },
    operation: (g) => { const st = g.spellTraps(${OPPO}); if (st.length) g.destroy(st[st.length - 1]); },
  });`, 'Remove 1 Spell Counter: destroy 1 opponent Spell/Trap.', true);
    }

    // ---- banish named own GY monster -> self boost (Blue-Eyes Alternative) ----
    if (out.length === 0 && /you can target 1 "([^"]+)" monster in your (?:graveyard|gy); banish it/.test(d) && /gains (\d+) atk/.test(d)) {
      const kw = d.match(/you can target 1 "([^"]+)" monster/)[1].toLowerCase();
      const amt = n(d.match(/gains (\d+) atk/)[1]);
      T(out, 'ignition', `c.ignition({
    description: 'Target 1 "${kw}" monster in your GY; banish it: this card gains ${amt} ATK (turn approximation).',
    condition: (g) => g.grave(g.player).some((h) => h.isMonster() && h.name.toLowerCase().includes(${esc(kw)})),
    limit: { count: 1 },
    operation: async (g) => {
      const pool = g.grave(g.player).filter((h) => h.isMonster() && h.name.toLowerCase().includes(${esc(kw)}));
      if (!pool.length) return;
      const ts = await g.selectCards({ from: pool, min: 1, max: 1, title: 'Banish 1 ${kw} monster' });
      if (!ts.length) return;
      g.banish(ts[0]);
      g.modifyStat(g.card, { atk: ${amt} }, { duration: 'end_turn' });
    },
  });`, `Banish 1 "${kw}" monster in your GY: gain ${amt} ATK.`, true);
    }

    // ---- Exodia-style: material-only guard already handled; pendulum monsters ----
    if (out.length === 0 && /\[ pendulum effect \]/.test(d) && /\[ monster effect \]/.test(d)) {
      const monPart = d.split('[ monster effect ]')[1] || '';
      const destroySelf = /you can destroy this card, and if you do, take 1 "([^"]+)" from your hand or deck/.exec(d) || /you can destroy this card, and if you do, special summon 1 [\w -]*"([\w -]+?)"[\w -]*from your extra deck/.exec(d);
      if (destroySelf) {
        const kw = (destroySelf[1] || '').toLowerCase();
        T(out, 'ignition', `c.ignition({
    description: 'Destroy this card: take 1 ${kw || "matching"} card (Pendulum approximation).',
    condition: (g) => ${kw ? `g.deck(g.player).some((h) => h.name.toLowerCase().includes(${esc(kw)})) || g.extraDeck(g.player).some((h) => h.name.toLowerCase().includes(${esc(kw)}))` : 'true'},
    limit: { count: 1 },
    operation: async (g) => {
      const pool = [...g.deck(g.player), ...g.extraDeck(g.player)].filter((h) => h.name.toLowerCase().includes(${esc(kw)}));
      if (!pool.length) return;
      g.destroy(g.card);
      const ts = await g.selectCards({ from: pool, min: 1, max: 1, title: 'Take 1 card' });
      if (ts.length) {
        if (ts[0].isMonster() && g.freeMonsterZones(g.player) > 0) g.specialSummon(ts[0]);
        else { g.toHand(ts[0]); g.shuffle(g.player); }
      }
    },
  });`, 'Destroy this card: take the named card (Pendulum approximation).', true);
      }
    }

    // ---- pure Ritual monsters: hand ignition ritual approximation ----
    if (out.length === 0 && (/(?:can only be ritual summoned|you can ritual summon this card with)/.test(d)) && isMonster) {
      const lvNeed = n((d.match(/total level stars? equal (\d+) or more|total levels? equal (\d+) or more|whose total levels? equal (\d+)/) || [])[1] || (d.match(/levels? equal (\d+) or more/) || [])[1] || 0);
      T(out, 'ignition', `c.ignition({
    range: ['hand'],
    description: 'Ritual Summon this card (approximation): tribute monsters from your hand/field with total Level >= ${lvNeed || 'its Level'}.',
    condition: (g) => g.freeMonsterZones(g.player) > 0,
    limit: { count: 1, per: 'duel' },
    operation: async (g) => {
      const pool = [...g.hand(g.player).filter((h) => h.isMonster() && h.uid !== g.card?.uid), ...g.monsters(g.player).filter((h) => !h.raw.faceDown)];
      if (!pool.length) return;
      const ts = await g.selectCards({ from: pool, min: 1, max: pool.length, title: 'Tribute monsters for the Ritual Summon' });
      if (!ts.length) return;
      let total = 0; for (const t of ts) total += Number(t.level || 0);
      if (${lvNeed} && total < ${lvNeed}) { g.log('Total Level too low (' + total + ' < ${lvNeed})'); return; }
      for (const t of ts) g.sendToGrave(t, { reason: 'tribute' });
      g.specialSummon(g.card, { position: 'attack' });
    },
  });`, 'Ritual Summon this card by tributing monsters with sufficient total Level.', true);
    }

    // ---- battle damage -> LP damage (Cyber Angel Benten) ----
    if (out.length === 0 && /if this card destroys a monster by battle and sends it to the (?:graveyard|gy): inflict damage/.test(d)) {
      T(out, 'trigger', `c.trigger({
    event: 'battle_destroyed',
    description: 'If this card destroys a monster by battle: inflict damage to your opponent equal to that monster\\'s original ATK.',
    condition: (g) => g.eventCard && g.event.by === ${SELF_UID},
    operation: (g) => { if (g.eventCard) g.damage(${OPPO}, Number(g.eventCard.baseAtk || 0)); },
  });`, 'If this destroys a monster by battle: inflict damage equal to its original ATK.', true);
    }

    // ---- destroyed by battle -> SS from GY (Cyber Phoenix family) ----
    if (out.length === 0 && /when this card is destroyed by battle and sent to the (?:graveyard|gy): (?:you can )?special summon (\d+) (.+?) monster from your (?:graveyard|gy)/.test(d)) {
      const race = (/special summon (\d+) (.+?) monster from your (?:graveyard|gy)/.exec(d) || [])[2]?.replace(/-type$/, '').trim().toLowerCase();
      T(out, 'trigger', `c.trigger({
    event: 'battle_destroyed',
    description: 'When this card is destroyed by battle: Special Summon 1 matching monster from your GY.',
    condition: (g) => g.eventCard && g.eventCard.uid === ${SELF_UID} && g.freeMonsterZones(g.player) > 0,
    operation: async (g) => {
      const pool = g.grave(g.player).filter((h) => h.isMonster()${race && race !== 'matching' ? ` && String(h.race || '').toLowerCase() === ${esc(race)}` : ''});
      if (!pool.length) return;
      const ts = await g.selectCards({ from: pool, min: 1, max: 1, title: 'Special Summon 1 monster from your GY' });
      if (ts.length) g.specialSummon(ts[0]);
    },
  });`, 'When destroyed by battle: Special Summon a matching monster from your GY.', true);
    }

    // ---- destroyed trigger -> SS named monster from GY (Chimera) ----
    if (out.length === 0 && /when this card is destroyed: you can target 1 ("[^"]+"|\w[\w -]*?) (?:or 1 [\w" -]+? )?(?:monster )?in your (?:graveyard|gy); special summon/.test(d)) {
      const kw = (/target 1 "([^"]+)"(?: or 1 "([^"]+)")?/.exec(d) || [])[1]?.toLowerCase();
      T(out, 'trigger', `c.trigger({
    event: 'destroyed',
    description: 'When this card is destroyed: Special Summon 1 matching monster from your GY.',
    condition: (g) => g.eventCard && g.eventCard.uid === ${SELF_UID} && g.freeMonsterZones(g.player) > 0 && g.grave(g.player).some((h) => h.isMonster()${kw ? ` && h.name.toLowerCase().includes(${esc(kw)})` : ''}),
    operation: async (g) => {
      const pool = g.grave(g.player).filter((h) => h.isMonster()${kw ? ` && h.name.toLowerCase().includes(${esc(kw)})` : ''});
      if (!pool.length) return;
      const ts = await g.selectCards({ from: pool, min: 1, max: 1, title: 'Special Summon 1 monster from your GY' });
      if (ts.length) g.specialSummon(ts[0]);
    },
  });`, 'When this card is destroyed: Special Summon a matching monster from your GY.', true);
    }

    // ---- Danger! reveal family ----
    if (out.length === 0 && /you can reveal this card in your hand/.test(d) && /special summon (?:this card|it)/.test(d)) {
      T(out, 'ignition', `c.ignition({
    range: ['hand'],
    description: 'Reveal this card: your opponent randomly picks 1 card from your hand to discard. If it was not a "Danger!" monster, Special Summon this card.',
    condition: (g) => g.freeMonsterZones(g.player) > 0,
    limit: { count: 1 },
    operation: (g) => {
      const hand = g.hand(g.player).filter((h) => h.uid !== g.card?.uid);
      if (hand.length) {
        const pick = hand[g.random(hand.length)];
        g.discard(pick, { reason: 'effect' });
        if (!pick.name.toLowerCase().includes('danger')) g.specialSummon(g.card);
        else g.toHand(g.card);
      } else g.specialSummon(g.card);
    },
  });`, 'Reveal: opponent discards a random card of yours; if not a "Danger!" monster, SS this card.', true);
    }

    // ---- Droll & Lock Bird ----
    if (out.length === 0 && /if a card\(s\) is added from the main deck to your opponent's hand/.test(d)) {
      T(out, 'trigger', `c.trigger({
    event: 'added_to_hand', range: ['hand'], speed: 2,
    description: 'If a card is added from the Main Deck to your opponent\\'s hand: send this card to the GY; for the rest of this turn they cannot add/draw (log approximation).',
    condition: (g) => g.event.player === ${OPPO} && g.event.from === 'deck',
    operation: (g) => { g.sendToGrave(g.card, { reason: 'cost' }); g.log('Your opponent cannot add cards from the Deck to the hand for the rest of the turn (approximation).'); },
  });`, 'When opponent adds from Deck: send this to GY, restrict their draws this turn.', true);
    }

    // ---- send-self negate effects target (Effect Veiler / Ghost Mourner) ----
    if (out.length === 0 && /you can send this card (?:from your hand )?to the (?:graveyard|gy), then target 1 effect monster your opponent controls; negate/.test(d)) {
      T(out, 'quick', `c.quick({
    range: ['hand'],
    description: 'Send this card to the GY: negate the effects of 1 Effect Monster your opponent controls (until end of turn).',
    condition: (g) => g.monsters(${OPPO}).filter((h) => !h.raw.faceDown && h.isEffect()).length > 0,
    cost: (g) => { g.sendToGrave(g.card, { reason: 'cost' }); },
    operation: async (g) => {
      const pool = g.monsters(${OPPO}).filter((h) => !h.raw.faceDown && h.isEffect());
      if (!pool.length) return;
      const ts = await g.selectCards({ from: pool, min: 1, max: 1, title: 'Negate 1 monster\\'s effects' });
      if (ts.length) g.addProp(ts[0], 'negated_effects', { duration: 'end_turn' });
    },
  });`, 'Send this card to GY: negate 1 opponent Effect Monster (end of turn).', false);
    }

    // ---- Eldlich GY effect ----
    if (out.length === 0 && /if this card is in your gy: you can send 1 spell\/trap you control to the gy; special summon this card/.test(d)) {
      T(out, 'ignition', `c.ignition({
    range: ['grave'],
    description: 'Send 1 Spell/Trap you control to the GY: Special Summon this card from your GY.',
    condition: (g) => g.spellTraps(g.player).length > 0 && g.freeMonsterZones(g.player) > 0,
    limit: { count: 1 },
    cost: (g) => { const st = g.spellTraps(g.player); if (!st.length) return false; g.sendToGrave(st[0], { reason: 'cost' }); },
    operation: (g) => { g.specialSummon(g.card); },
  });`, 'Send 1 Spell/Trap you control to GY: SS this card from GY.', true);
    }

    // ---- HERO on-summon search / GY search (Stratos / Shadow Mist) ----
    if (out.length === 0 && /when this card is normal or special summoned: you can add 1 "([\w -]+?)" monster from your deck to your hand/.test(d)) {
      const kw = d.match(/when this card is normal or special summoned: you can add 1 "([\w -]+?)" monster/)[1].toLowerCase();
      T(out, 'trigger', `c.trigger({
    event: 'summoned',
    description: 'When this card is Summoned: add 1 "${kw}" monster from your Deck to your hand.',
    condition: (g) => g.eventCard && g.eventCard.uid === ${SELF_UID} && g.deck(g.player).some((h) => h.isMonster() && h.name.toLowerCase().includes(${esc(kw)})),
    operation: async (g) => {
      const pool = g.deck(g.player).filter((h) => h.isMonster() && h.name.toLowerCase().includes(${esc(kw)}));
      if (!pool.length) return;
      const ts = await g.selectCards({ from: pool, min: 1, max: 1, title: 'Add 1 ${kw} monster' });
      if (ts.length) { g.toHand(ts); g.shuffle(g.player); }
    },
  });`, `When Summoned: add 1 "${kw}" monster from Deck to hand.`, false);
    }
    if (out.length === 0 && /if this card is sent to the (?:graveyard|gy): you can add 1 "([\w -]+?)" monster from your deck to your hand/.test(d)) {
      const kw = d.match(/if this card is sent to the (?:graveyard|gy): you can add 1 "([\w -]+?)" monster/)[1].toLowerCase();
      T(out, 'trigger', `c.trigger({
    event: 'sent_to_grave', range: ['grave'],
    description: 'If this card is sent to the GY: add 1 "${kw}" monster from your Deck to your hand.',
    condition: (g) => g.eventCard && g.eventCard.uid === ${SELF_UID} && g.deck(g.player).some((h) => h.isMonster() && h.name.toLowerCase().includes(${esc(kw)})),
    operation: async (g) => {
      const pool = g.deck(g.player).filter((h) => h.isMonster() && h.name.toLowerCase().includes(${esc(kw)}));
      if (!pool.length) return;
      const ts = await g.selectCards({ from: pool, min: 1, max: 1, title: 'Add 1 ${kw} monster' });
      if (ts.length) { g.toHand(ts); g.shuffle(g.player); }
    },
  });`, `If sent to GY: add 1 "${kw}" monster from Deck to hand.`, false);
    }

    // ---- Gem-Knight Master Diamond: per-GY boost ----
    if (out.length === 0 && /gains (\d+) atk for each "([\w-]+)" monster in your (?:graveyard|gy)/.test(d)) {
      const per = n(d.match(/gains (\d+) atk for each/)[1]);
      const kw = d.match(/for each "([\w-]+)" monster/)[1].toLowerCase();
      T(out, 'continuous', `c.continuous({ stat: { atk: (g) => g.grave(g.player).filter((h) => h.name.toLowerCase().includes(${esc(kw)}) || h.name.toLowerCase().includes('gem-')).length * ${per} }, appliesTo: (g, t) => t.uid === ${SELF_UID}, description: 'Gains ${per} ATK for each "${kw}" monster in your GY.' });`,
        `Gains ${per} ATK for each "${kw}" monster in your GY.`, true);
    }

    // ---- Zielgigas: pay 1000 -> draw 1 ----
    if (out.length === 0 && /once per turn: you can pay (\d+) life points; draw 1 card/.test(d)) {
      const pay = n(d.match(/you can pay (\d+) life points/)[1]);
      T(out, 'ignition', `c.ignition({
    description: 'Pay ${pay} LP: draw 1 card.',
    condition: (g) => g.lp(g.player) > ${pay} && g.canDraw(g.player, 1),
    limit: { count: 1 },
    cost: (g) => { g.damage(g.player, ${pay}, { reason: 'cost' }); },
    operation: (g) => { const c3 = g.draw(g.player, 1); g.reveal(c3); },
  });`, `Pay ${pay} LP: draw 1 card and reveal it.`, false);
    }

    // ---- Goblin Attack Force ----
    if (out.length === 0 && /if this card attacks, it is changed to defense position at the end of the battle phase/.test(d)) {
      T(out, 'trigger', `c.trigger({
    event: 'battle_end',
    description: 'After attacking: this card is changed to Defense Position and cannot change its battle position (approximation).',
    condition: (g) => g.attack && g.attack.attacker && g.attack.attacker.uid === ${SELF_UID} && g.card && g.card.onField,
    operation: (g) => { g.changePosition(g.card, 'defense'); g.addProp(g.card, 'cannot_change_position', { duration: 'end_turn' }); },
  });`, 'After attacking: changed to Defense Position.', true);
    }

    // ---- Honest ----
    if (out.length === 0 && /you can return this face-up card from the field to the hand/.test(d)) {
      T(out, 'ignition', `c.ignition({
    description: 'Return this face-up card to the hand.',
    condition: (g) => g.card && g.card.onField,
    limit: { count: 1 },
    operation: (g) => { g.toHand(g.card); },
  });`, 'Return this face-up card to the hand.', true);
    }

    // ---- Link summon search (Isolde / Knightmare Unicorn / Electrumite / Mekk-Knight) ----
    if (out.length === 0 && /if this card is link summoned: you can (?:add|discard)/.test(d)) {
      const kw = (/add 1 (warrior|dragon|pendulum|spell|monster|warr[\w-]*) monster from your deck/.exec(d) || /add 1 ([\w -]+?)(?: monster)? from your deck/.exec(d) || [])[1]?.toLowerCase();
      const discardFirst = /you can discard 1 card, then target 1 card on the field; shuffle it into the deck/.test(d);
      if (discardFirst) {
        T(out, 'trigger', `c.trigger({
    event: 'special_summoned',
    description: 'If this card is Link Summoned: discard 1 card, then target 1 card on the field; shuffle it into the Deck.',
    condition: (g) => g.eventCard && g.eventCard.uid === ${SELF_UID} && g.hand(g.player).length > 0,
    operation: async (g) => {
      const hs = await g.selectCards({ from: g.hand(g.player), min: 1, max: 1, title: 'Discard 1 card' });
      if (!hs.length) return;
      g.discard(hs[0], { reason: 'cost' });
      const pool = g.cards({ player: 'both', location: ['monster', 'spell', 'field'] }).filter((h) => h.uid !== ${SELF_UID});
      if (!pool.length) return;
      const ts = await g.selectCards({ from: pool, min: 1, max: 1, title: 'Shuffle 1 card into the Deck' });
      if (ts.length) g.toDeck(ts, { position: 'shuffle' });
    },
  });`, 'If Link Summoned: discard 1, shuffle 1 card on the field into the Deck.', true);
      } else if (kw) {
        T(out, 'trigger', `c.trigger({
    event: 'special_summoned',
    description: 'If this card is Link Summoned: add 1 ${kw} card from your Deck to your hand.',
    condition: (g) => g.eventCard && g.eventCard.uid === ${SELF_UID} && g.deck(g.player).some((h) => h.name.toLowerCase().includes(${esc(kw)}) || String(h.race || '').toLowerCase() === ${esc(kw)}),
    operation: async (g) => {
      const pool = g.deck(g.player).filter((h) => h.name.toLowerCase().includes(${esc(kw)}) || String(h.race || '').toLowerCase() === ${esc(kw)});
      if (!pool.length) return;
      const ts = await g.selectCards({ from: pool, min: 1, max: 1, title: 'Add 1 card to hand' });
      if (ts.length) { g.toHand(ts); g.shuffle(g.player); }
    },
  });`, `If Link Summoned: add 1 ${kw} card from Deck to hand.`, true);
      }
    }

    // ---- Junk Synchron style: on summon SS from GY by level ----
    if (out.length === 0 && /you can target 1 level (\d+) or lower monster in your (?:graveyard|gy); special summon/.test(d)) {
      const lvMax = n(d.match(/target 1 level (\d+) or lower monster/)[1]);
      T(out, 'trigger', `c.trigger({
    event: 'summoned',
    description: 'When this card is Normal Summoned: Special Summon 1 Level ${lvMax} or lower monster from your GY in Defense Position.',
    condition: (g) => g.eventCard && g.eventCard.uid === ${SELF_UID} && g.freeMonsterZones(g.player) > 0 && g.grave(g.player).some((h) => h.isMonster() && Number(h.level || 0) <= ${lvMax}),
    operation: async (g) => {
      const pool = g.grave(g.player).filter((h) => h.isMonster() && Number(h.level || 0) <= ${lvMax});
      if (!pool.length) return;
      const ts = await g.selectCards({ from: pool, min: 1, max: 1, title: 'Special Summon 1 monster from your GY' });
      if (ts.length) g.specialSummon(ts[0], { position: 'defense' });
    },
  });`, `When Normal Summoned: SS 1 Level ${lvMax}- monster from GY in Defense.`, false);
    }

    // ---- detach misc branches (Gustav Max damage, Dugares draw, Utopia Lightning setAtk, Abyssgaios negate) ----
    if (out.length === 0 && /detach 1 (?:xyz )?material/.test(d) && /inflict (\d+) damage/.test(d)) {
      const amt = n(d.match(/inflict (\d+) damage/)[1]);
      T(out, 'ignition', `c.ignition({
    description: 'Detach 1 material: inflict ${amt} damage to your opponent.',
    condition: (g) => ((g.card && g.card.raw && g.card.raw.materials) || []).length >= 1,
    limit: { count: 1 },
    operation: (g) => { ${detachCode(1)} g.damage(${OPPO}, ${amt}); },
  });`, 'Detach 1 material: inflict 2000 damage.', true);
    }
    if (out.length === 0 && /detach 2 materials? from this card, then activate 1 of the following effects/.test(d)) {
      T(out, 'ignition', `c.ignition({
    description: 'Detach 2 materials: draw 2 cards, then discard 1 card.',
    condition: (g) => ((g.card && g.card.raw && g.card.raw.materials) || []).length >= 2 && g.canDraw(g.player, 2),
    limit: { count: 1 },
    operation: async (g) => {
      ${detachCode(2)}
      g.draw(g.player, 2);
      const hs = await g.selectCards({ from: g.hand(g.player), min: 1, max: 1, title: 'Discard 1 card' });
      if (hs.length) g.discard(hs[0], { reason: 'effect' });
    },
  });`, 'Detach 2 materials: draw 2, discard 1.', true);
    }
    if (out.length === 0 && /detach 2 materials? from this card.*this card'?s? atk becomes (\d+)/.test(d) || (out.length === 0 && /detach 2 materials? from this card.*atk becomes (\d+)/.test(d))) {
      const set = n(d.match(/atk becomes (\d+)/)[1]);
      T(out, 'ignition', `c.ignition({
    description: 'Detach 2 materials: this card\\'s ATK becomes ${set} until the end of this turn.',
    condition: (g) => ((g.card && g.card.raw && g.card.raw.materials) || []).length >= 2,
    limit: { count: 1 },
    operation: (g) => { ${detachCode(2)} g.modifyStat(g.card, { setAtk: ${set} }, { duration: 'end_turn' }); },
  });`, `Detach 2 materials: ATK becomes ${set}.`, true);
    }
    if (out.length === 0 && /detach 1 (?:xyz )?material from this card;? (?:this turn, )?face-up monsters your opponent (?:controls|control) cannot activate their effects/.test(d)) {
      T(out, 'ignition', `c.ignition({
    description: 'Detach 1 material: opponent face-up monsters cannot activate effects this turn.',
    condition: (g) => ((g.card && g.card.raw && g.card.raw.materials) || []).length >= 1 && g.monsters(${OPPO}).length > 0,
    limit: { count: 1 },
    operation: (g) => { ${detachCode(1)} for (const m of g.monsters(${OPPO}).filter((h) => !h.raw.faceDown)) g.addProp(m, 'negated_effects', { duration: 'end_turn' }); },
  });`, 'Detach 1 material: negate opponent monster effects this turn.', true);
    }
    if (out.length === 0 && /detach 1 (?:xyz )?material from this card, then target 1 spell\/trap on the field; destroy/.test(d)) {
      T(out, 'quick', `c.quick({
    description: 'Detach 1 material (Quick Effect): target 1 Spell/Trap on the field; destroy it.',
    condition: (g) => ((g.card && g.card.raw && g.card.raw.materials) || []).length >= 1 && g.spellTraps('both').length > 0,
    limit: { count: 1 },
    operation: async (g) => {
      ${detachCode(1)}
      const pool = g.spellTraps('both');
      if (!pool.length) return;
      const ts = await g.selectCards({ from: pool, min: 1, max: 1, title: 'Destroy 1 Spell/Trap' });
      if (ts.length) g.destroy(ts);
    },
  });`, 'Detach 1 material: destroy 1 Spell/Trap on the field.', true);
    }
    if (out.length === 0 && /detach 1 material from this card, then target 1 face-up monster on the field; it loses (\d+) atk/.test(d)) {
      const amt = n(d.match(/it loses (\d+) atk/)[1]);
      T(out, 'quick', `c.quick({
    description: 'Detach 1 material (Quick Effect): 1 face-up monster loses ${amt} ATK/DEF.',
    condition: (g) => ((g.card && g.card.raw && g.card.raw.materials) || []).length >= 1 && g.monsters('both').filter((h) => !h.raw.faceDown && h.uid !== ${SELF_UID}).length > 0,
    limit: { count: 1 },
    operation: async (g) => {
      ${detachCode(1)}
      const pool = g.monsters('both').filter((h) => !h.raw.faceDown && h.uid !== ${SELF_UID});
      if (!pool.length) return;
      const ts = await g.selectCards({ from: pool, min: 1, max: 1, title: 'Weaken 1 monster' });
      if (ts.length) g.modifyStat(ts[0], { atk: -${amt}, def: -${amt} }, { duration: 'end_turn' });
    },
  });`, `Detach 1 material: 1 monster loses ${amt} ATK/DEF.`, true);
    }

    // ---- Xyz / Link protection statements ----
    if (out.length === 0 && /neither player can target this card with (?:monster )?effects/.test(d)) {
      T(out, 'continuous', `c.continuous({ props: ['cannot_be_targeted'], appliesTo: (g, t) => t.uid === ${SELF_UID}, description: 'Neither player can target this card with monster effects.' });`,
        'Neither player can target this card with effects.', true);
    }
    if (out.length === 0 && /your opponent cannot target this card/.test(d)) {
      T(out, 'continuous', `c.continuous({ props: ['cannot_be_targeted'], appliesTo: (g, t) => t.uid === ${SELF_UID}, description: 'Your opponent cannot target this card with card effects.' });`,
        'Your opponent cannot target this card.', true);
    }

    // ---- Abyssgaios continuous ----
    if (out.length === 0 && /while this face-up card has xyz material, level (\d+) or higher monsters cannot attack/.test(d)) {
      const lv = n(d.match(/level (\d+) or higher monsters cannot attack/)[1]);
      T(out, 'continuous', `c.continuous({ props: ['cannot_attack'], appliesTo: (g, t) => g.monsters(${OPPO}).some((h) => h.uid === t.uid) && Number(t.level || 0) >= ${lv} && ((g.card && g.card.raw && g.card.raw.materials) || []).length > 0, description: 'While this card has material: Level ${lv}+ opponent monsters cannot attack.' });`,
        `While it has material: Level ${lv}+ monsters cannot attack.`, true);
    }

    // ---- Nemleria/Prank-Kids sent-to-grave-as-material ----
    if (out.length === 0 && /if this card is sent to the (?:graveyard|gy) as material/.test(d)) {
      const effect = /gain (\d+) lp/.test(d) ? 'heal' : /send 1 "([\w-]+)" card from your deck to the gy/.test(d) ? 'mill' : /banish 1 card from your hand, and if you do, draw 1 card/.test(d) ? 'banishdraw' : 'heal';
      if (effect === 'heal') {
        const amt = n(d.match(/gain (\d+) lp/)[1]) || 1000;
        T(out, 'trigger', `c.trigger({
    event: 'sent_to_grave', range: ['grave'],
    description: 'If sent to the GY as material: gain ${amt} LP.',
    condition: (g) => g.eventCard && g.eventCard.uid === ${SELF_UID} && g.event.from === 'monster',
    operation: (g) => { g.heal(g.player, ${amt}); },
  });`, `If sent to GY as material: gain ${amt} LP.`, true);
      } else if (effect === 'mill') {
        const kw = d.match(/send 1 "([\w-]+)" card from your deck to the gy/)[1].toLowerCase();
        T(out, 'trigger', `c.trigger({
    event: 'sent_to_grave', range: ['grave'],
    description: 'If sent to the GY as material: send 1 "${kw}" card from your Deck to the GY.',
    condition: (g) => g.eventCard && g.eventCard.uid === ${SELF_UID} && g.event.from === 'monster' && g.deck(g.player).some((h) => h.name.toLowerCase().includes(${esc(kw)})),
    operation: async (g) => {
      const pool = g.deck(g.player).filter((h) => h.name.toLowerCase().includes(${esc(kw)}));
      if (!pool.length) return;
      const ts = await g.selectCards({ from: pool, min: 1, max: 1, title: 'Send 1 ${kw} card to GY' });
      if (ts.length) { g.sendToGrave(ts); g.shuffle(g.player); }
    },
  });`, `If sent to GY as material: send 1 "${kw}" card from Deck to GY.`, true);
      } else {
        T(out, 'trigger', `c.trigger({
    event: 'sent_to_grave', range: ['grave'],
    description: 'If sent to the GY as material: banish 1 card from your hand, then draw 1 card.',
    condition: (g) => g.eventCard && g.eventCard.uid === ${SELF_UID} && g.event.from === 'monster',
    operation: (g) => {
      const hand = g.hand(g.player);
      if (hand.length) g.banish(hand[g.random(hand.length)]);
      if (g.canDraw(g.player, 1)) g.draw(g.player, 1);
    },
  });`, 'If sent to GY as material: banish 1 card from your hand, draw 1.', true);
      }
    }

    // ---- Predaplant counters ----
    if (out.length === 0 && /place 1 predator counter on it/.test(d)) {
      T(out, 'quick', `c.quick({
    description: 'Once per turn: target 1 face-up opponent monster; place a Predator Counter on it (its effects are negated while it has one - approximation).',
    condition: (g) => g.monsters(${OPPO}).filter((h) => !h.raw.faceDown).length > 0,
    limit: { count: 1 },
    operation: async (g) => {
      const pool = g.monsters(${OPPO}).filter((h) => !h.raw.faceDown);
      if (!pool.length) return;
      const ts = await g.selectCards({ from: pool, min: 1, max: 1, title: 'Place a Predator Counter' });
      if (ts.length) g.addProp(ts[0], 'negated_effects', { duration: 'end_turn' });
    },
  });`, 'Target 1 opponent monster: negate its effects (Predator Counter approximation).', true);
    }

    // ---- Salamangreat / Sky Striker / Hieratic / Guardragon misc ----
    if (out.length === 0 && /you can tribute this card, then target 1 monster you control; it cannot be destroyed/.test(d)) {
      T(out, 'quick', `c.quick({
    description: 'Tribute this card: 1 monster you control cannot be destroyed by your opponent\\'s card effects this turn.',
    condition: (g) => g.monsters(g.player).filter((h) => h.uid !== ${SELF_UID}).length > 0,
    cost: (g) => { g.sendToGrave(g.card, { reason: 'tribute' }); },
    operation: async (g) => {
      const pool = g.monsters(g.player);
      if (!pool.length) return;
      const ts = await g.selectCards({ from: pool, min: 1, max: 1, title: 'Protect 1 monster' });
      if (ts.length) g.addProp(ts[0], 'indestructible_effect', { duration: 'end_turn' });
    },
  });`, 'Tribute this card: protect 1 monster from destruction this turn.', true);
    }
    if (out.length === 0 && /you can tribute this card; special summon 1 "sky striker ace" monster from your extra deck/.test(d)) {
      T(out, 'quick', `c.quick({
    description: 'Tribute this card: Special Summon 1 "Sky Striker Ace" monster from your Extra Deck.',
    condition: (g) => g.freeMonsterZones(g.player) > 0 && g.extraDeck(g.player).some((h) => h.name.toLowerCase().includes('sky striker ace')),
    cost: (g) => { g.sendToGrave(g.card, { reason: 'tribute' }); },
    operation: async (g) => {
      const pool = g.extraDeck(g.player).filter((h) => h.name.toLowerCase().includes('sky striker ace'));
      if (!pool.length) return;
      const ts = await g.selectCards({ from: pool, min: 1, max: 1, title: 'Special Summon 1 Sky Striker Ace' });
      if (ts.length) g.specialSummon(ts[0]);
    },
  });`, 'Tribute this card: SS 1 Sky Striker Ace from the Extra Deck.', true);
    }
    if (out.length === 0 && /if this card is special summoned: you can target 1 "([\w -]+?)" spell in your (?:graveyard|gy); add it to your hand/.test(d)) {
      const kw = d.match(/target 1 "([\w -]+?)" spell in your (?:graveyard|gy)/)[1].toLowerCase();
      T(out, 'trigger', `c.trigger({
    event: 'special_summoned',
    description: 'If this card is Special Summoned: add 1 "${kw}" Spell from your GY to your hand.',
    condition: (g) => g.eventCard && g.eventCard.uid === ${SELF_UID} && g.grave(g.player).some((h) => h.isSpell() && h.name.toLowerCase().includes(${esc(kw)})),
    operation: async (g) => {
      const pool = g.grave(g.player).filter((h) => h.isSpell() && h.name.toLowerCase().includes(${esc(kw)}));
      if (!pool.length) return;
      const ts = await g.selectCards({ from: pool, min: 1, max: 1, title: 'Add 1 Spell from GY' });
      if (ts.length) g.toHand(ts);
    },
  });`, `If Special Summoned: add 1 "${kw}" Spell from GY to hand.`, false);
    }
    if (out.length === 0 && /monsters your opponent controls lose (\d+) atk\/def for each spell in your (?:graveyard|gy)/.test(d)) {
      const per = n(d.match(/lose (\d+) atk\/def for each spell/)[1]);
      T(out, 'continuous', `c.continuous({ stat: { atk: (g) => -${per} * g.grave(g.player).filter((h) => h.isSpell()).length, def: (g) => -${per} * g.grave(g.player).filter((h) => h.isSpell()).length }, appliesTo: (g, t) => g.monsters(${OPPO}).some((h) => h.uid === t.uid), description: 'Opponent monsters lose ${per} ATK/DEF for each Spell in your GY.' });`,
        `Opponent monsters lose ${per} ATK/DEF per Spell in your GY.`, true);
    }
    if (out.length === 0 && /you can tribute 1 monster from your hand or field.*special summon 1 dragon monster from your hand or deck/.test(d)) {
      T(out, 'ignition', `c.ignition({
    description: 'Tribute 1 monster: Special Summon 1 Dragon monster from your hand or Deck in Defense Position.',
    condition: (g) => g.freeMonsterZones(g.player) > 0 && (g.hand(g.player).some((h) => h.isMonster() && String(h.race || '').toLowerCase() === 'dragon') || g.deck(g.player).some((h) => h.isMonster() && String(h.race || '').toLowerCase() === 'dragon')),
    limit: { count: 1 },
    cost: async (g) => {
      const pool = [...g.hand(g.player).filter((h) => h.isMonster()), ...g.monsters(g.player)];
      if (!pool.length) return false;
      const ts = await g.selectCards({ from: pool, min: 1, max: 1, title: 'Tribute 1 monster' });
      if (!ts.length) return false;
      g.sendToGrave(ts[0], { reason: 'tribute' });
    },
    operation: async (g) => {
      const pool = [...g.hand(g.player), ...g.deck(g.player)].filter((h) => h.isMonster() && String(h.race || '').toLowerCase() === 'dragon');
      if (!pool.length) return;
      const ts = await g.selectCards({ from: pool, min: 1, max: 1, title: 'Special Summon 1 Dragon' });
      if (ts.length) g.specialSummon(ts[0], { position: 'defense' });
    },
  });`, 'Tribute 1 monster: SS 1 Dragon from hand/Deck in Defense.', true);
    }
    if (out.length === 0 && /during your main phase: you can special summon 1 dragon monster from your (?:graveyard|gy|extra deck)/.test(d)) {
      const from = /extra deck/.test(d) ? 'extra' : 'grave';
      T(out, 'ignition', `c.ignition({
    description: 'Special Summon 1 Dragon monster from your ${from === 'extra' ? 'Extra Deck' : 'GY'} (approximation).',
    condition: (g) => g.freeMonsterZones(g.player) > 0 && !!(${pick({ type: 'monster', race: 'dragon' }, from)}),
    limit: { count: 1 },
    operation: async (g) => {
      const pool = g.cards({ player: g.player, location: ${esc(from)}, filter: (h) => h.isMonster() && String(h.race || '').toLowerCase() === 'dragon' });
      if (!pool.length) return;
      const ts = await g.selectCards({ from: pool, min: 1, max: 1, title: 'Special Summon 1 Dragon' });
      if (ts.length) g.specialSummon(ts[0], { position: 'defense' });
    },
  });`, `Special Summon 1 Dragon from your ${from}.`, true);
    }

    // ---- Winged Kuriboh / Treeborn / Twin-Headed Behemoth / Nimble / Supay / Space-Time etc. ----
    if (out.length === 0 && /if this card on the field is destroyed and sent to the (?:graveyard|gy): for the rest of this turn, you take no battle damage/.test(d)) {
      T(out, 'trigger', `c.trigger({
    event: 'sent_to_grave', range: ['grave'], mandatory: true,
    description: 'If this card is destroyed and sent to the GY: you take no battle damage for the rest of the turn.',
    condition: (g) => g.eventCard && g.eventCard.uid === ${SELF_UID} && g.event.from === 'monster',
    operation: (g) => { g.noBattleDamage(g.player); },
  });`, 'If destroyed and sent to GY: no battle damage for the rest of the turn.', false);
    }
    if (out.length === 0 && /during the end phase, if this card is in the gy because it was destroyed on the field and sent there this turn: you can special summon this card/.test(d)) {
      T(out, 'trigger', `c.trigger({
    event: 'phase_start', range: ['grave'],
    description: 'End Phase (if destroyed this turn): Special Summon this card from your GY with 1000 ATK/DEF.',
    condition: (g) => g.event.phase === 'end' && g.event.player === g.player && g.card?.location === 'grave' && g.freeMonsterZones(g.player) > 0,
    limit: { count: 1 },
    operation: (g) => {
      g.specialSummon(g.card);
      g.modifyStat(g.card, { setAtk: 1000, setDef: 1000 }, { duration: 'permanent' });
    },
  });`, 'End Phase: SS this card from GY with 1000 ATK/DEF.', true);
    }
    if (out.length === 0 && /when this card is destroyed by battle and sent to the (?:graveyard|gy): gain (\d+) life points/.test(d)) {
      const amt = n(d.match(/gain (\d+) life points/)[1]);
      T(out, 'trigger', `c.trigger({
    event: 'battle_destroyed', range: ['grave'],
    description: 'When destroyed by battle: gain ${amt} LP${/special summon any number of/.test(d) ? ', then Special Summon up to 2 copies from your Deck' : ''}.',
    condition: (g) => g.eventCard && g.eventCard.uid === ${SELF_UID},
    operation: (g) => {
      g.heal(g.player, ${amt});
      ${/special summon any number of/.test(d) ? `const copies = g.deck(g.player).filter((h) => h.id === ${card.id}).slice(0, Math.min(2, g.freeMonsterZones(g.player)));
      for (const cp of copies) g.specialSummon(cp, { position: 'defense' });` : ''}
    },
  });`, `When destroyed by battle: gain ${amt} LP${/special summon any number of/.test(d) ? ' and SS up to 2 copies from Deck' : ''}.`, false);
    }
    if (out.length === 0 && /when this card is sent from the field to the (?:graveyard|gy) by card effect: you can special summon 1 "([\w -]+?)" from your deck/.test(d)) {
      const kw = d.match(/special summon 1 "([\w -]+?)" from your deck/)[1].toLowerCase();
      T(out, 'trigger', `c.trigger({
    event: 'sent_to_grave', range: ['grave'],
    description: 'If sent from the field to the GY by a card effect: Special Summon 1 "${kw}" from your Deck.',
    condition: (g) => g.eventCard && g.eventCard.uid === ${SELF_UID} && g.event.from === 'monster' && g.deck(g.player).some((h) => h.name.toLowerCase().includes(${esc(kw)})) && g.freeMonsterZones(g.player) > 0,
    operation: async (g) => {
      const pool = g.deck(g.player).filter((h) => h.name.toLowerCase().includes(${esc(kw)}));
      if (!pool.length) return;
      const ts = await g.selectCards({ from: pool, min: 1, max: 1, title: 'Special Summon 1 ${kw}' });
      if (ts.length) g.specialSummon(ts[0]);
    },
  });`, `If sent from field to GY by effect: SS 1 "${kw}" from Deck.`, false);
    }
    if (out.length === 0 && /when this card is special summoned: target 1 face-up card your opponent controls; banish that target/.test(d)) {
      T(out, 'trigger', `c.trigger({
    event: 'special_summoned',
    description: 'When this card is Special Summoned: banish 1 face-up card your opponent controls.',
    condition: (g) => g.eventCard && g.eventCard.uid === ${SELF_UID} && g.cards({ player: ${OPPO}, location: ['monster', 'spell', 'field'], faceUp: true }).length > 0,
    operation: async (g) => {
      const pool = g.cards({ player: ${OPPO}, location: ['monster', 'spell', 'field'], faceUp: true });
      if (!pool.length) return;
      const ts = await g.selectCards({ from: pool, min: 1, max: 1, title: 'Banish 1 face-up card' });
      if (ts.length) g.banish(ts[0]);
    },
  });`, 'When Special Summoned: banish 1 face-up card your opponent controls.', false);
    }

    // ---- Thor / negation bosses ----
    if (out.length === 0 && /you can negate the effects of all face-up monsters your opponent currently controls/.test(d)) {
      T(out, 'ignition', `c.ignition({
    description: 'Negate the effects of all face-up opponent monsters (end of turn approximation).',
    condition: (g) => g.monsters(${OPPO}).filter((h) => !h.raw.faceDown).length > 0,
    limit: { count: 1 },
    operation: (g) => { for (const m of g.monsters(${OPPO}).filter((h) => !h.raw.faceDown)) g.addProp(m, 'negated_effects', { duration: 'end_turn' }); },
  });`, 'Negate the effects of all face-up opponent monsters.', true);
    }
// ---- unenforceable global rules -> printed text placeholder ----
    if (out.length === 0 && isMonster && /neither player can banish cards|neither player can special summon 2 or more|this link summoned card is unaffected by trap effects|if this synchro summoned monster would be used as a synchro material/.test(d)) {
      T(out, 'continuous', `c.continuous({ props: [], description: ${esc(card.desc)} });`, 'Printed text only (rules text not simulatable).', true);
    }
    // ---- detach instead of destruction (Blaze Dragon) ----
    if (out.length === 0 && /detach 1 material from this card instead/.test(d)) {
      T(out, 'continuous', `c.continuous({ props: [], description: ${esc(card.desc)} });`, 'Printed text only (destruction replacement by detaching material).', true);
    }
    // ----detach N -> destroy k opponent S/T (Raikiri) ----
    if (out.length === 0 && /detach 1 (?:xyz )?material, then target (?:up to )?(\d+) spell\/trap/.test(d)) {
      T(out, 'ignition', `c.ignition({
    description: 'Detach 1 material: destroy 1-2 Spells/Traps your opponent controls.',
    condition: (g) => ((g.card && g.card.raw && g.card.raw.materials) || []).length >= 1 && g.spellTraps(${OPPO}).length > 0,
    limit: { count: 1 },
    operation: async (g) => {
      ${detachCode(1)}
      const pool = g.spellTraps(${OPPO});
      if (!pool.length) return;
      const ts = await g.selectCards({ from: pool, min: 1, max: 2, title: 'Destroy Spells/Traps (max 2)' });
      if (ts.length) g.destroy(ts);
    },
  });`, 'Detach 1 material: destroy up to 2 opponent Spells/Traps.', true);
    }
    // ---- detach 2 -> send all other cards from field to GY (Zeus) ----
    if (out.length === 0 && /detach 2 materials? from this card; send all other cards from the field to the gy/.test(d)) {
      T(out, 'ignition', `c.ignition({
    description: 'Detach 2 materials: send all other cards from the field to the GY.',
    condition: (g) => ((g.card && g.card.raw && g.card.raw.materials) || []).length >= 2,
    limit: { count: 1 },
    operation: (g) => {
      ${detachCode(2)}
      g.sendToGrave(g.cards({ player: 'both', location: ['monster', 'spell', 'field'] }).filter((h) => h.uid !== ${SELF_UID}));
    },
  });`, 'Detach 2 materials: send all other cards from the field to the GY.', true);
    }
    // ---- attach opponent GY monster on SS (Dingirsu) ----
    if (out.length === 0 && /attach 1 (?:of your opponent's )?[\w ']*monsters? in (?:their|your opponent's) (?:graveyard|gy) to this card as material/.test(d)) {
      T(out, 'trigger', `c.trigger({
    event: 'special_summoned',
    description: 'If this card is Special Summoned: attach 1 monster from the opponent\\'s GY to this card as material.',
    condition: (g) => g.eventCard && g.eventCard.uid === ${SELF_UID} && g.grave(${OPPO}).some((h) => h.isMonster()),
    operation: async (g) => {
      const pool = g.grave(${OPPO}).filter((h) => h.isMonster());
      if (!pool.length) return;
      const ts = await g.selectCards({ from: pool, min: 1, max: 1, title: 'Attach 1 monster as material' });
      if (!ts.length) return;
      g.sendToGrave(ts[0]);
      g.card.raw.materials = [...(g.card.raw.materials || []), ts[0].raw.instanceId];
      g.log(ts[0].name + ' attached as material.');
    },
  });`, 'If Special Summoned: attach 1 monster from the opponent GY as material.', true);
    }
    // ---- destroyed by battle -> draw 1 (Cyber Phoenix tail) ----
    if (out.length === 0 && /when this card is destroyed by battle and sent to the (?:graveyard|gy): you can draw 1 card/.test(d)) {
      T(out, 'trigger', `c.trigger({
    event: 'battle_destroyed', range: ['grave'],
    description: 'When destroyed by battle and sent to the GY: draw 1 card.',
    condition: (g) => g.eventCard && g.eventCard.uid === ${SELF_UID},
    operation: (g) => { if (g.canDraw(g.player, 1)) g.draw(g.player, 1); },
  });`, 'When destroyed by battle: draw 1 card.', false);
    }
    // ---- Ancient Fairy Dragon: SS Level<=4 from hand ----
    if (out.length === 0 && /you can special summon 1 level (\d+) or lower monster from your hand/.test(d)) {
      const lvMax = n(d.match(/special summon 1 level (\d+) or lower monster from your hand/)[1]);
      T(out, 'ignition', `c.ignition({
    description: 'Once per turn: Special Summon 1 Level ${lvMax} or lower monster from your hand.',
    condition: (g) => g.freeMonsterZones(g.player) > 0 && g.hand(g.player).some((h) => h.isMonster() && Number(h.level || 0) <= ${lvMax}),
    limit: { count: 1 },
    operation: async (g) => {
      const pool = g.hand(g.player).filter((h) => h.isMonster() && Number(h.level || 0) <= ${lvMax});
      if (!pool.length) return;
      const ts = await g.selectCards({ from: pool, min: 1, max: 1, title: 'Special Summon 1 monster from your hand' });
      if (ts.length) g.specialSummon(ts[0]);
    },
  });`, `Once per turn: SS 1 Level ${lvMax}- monster from your hand.`, false);
    }
    // ---- Brionac: discard N bounce N ----
    if (out.length === 0 && /you can discard any number of cards to the gy, then target the same number of cards your opponent controls; return those cards to the hand/.test(d)) {
      T(out, 'ignition', `c.ignition({
    description: 'Discard up to 3 cards: return that many cards your opponent controls to the hand.',
    condition: (g) => g.hand(g.player).length > 0 && g.cards({ player: ${OPPO}, location: ['monster', 'spell', 'field'] }).length > 0,
    limit: { count: 1 },
    cost: async (g) => {
      const ts = await g.selectCards({ from: g.hand(g.player), min: 1, max: Math.min(3, g.hand(g.player).length), title: 'Discard up to 3 cards' });
      if (!ts.length) return false;
      g.setFlag(g.card, 'brionacN', ts.length);
      g.discard(ts, { reason: 'cost' });
    },
    operation: async (g) => {
      const k = g.flag(g.card, 'brionacN') || 1;
      const pool = g.cards({ player: ${OPPO}, location: ['monster', 'spell', 'field'] });
      if (!pool.length) return;
      const ts = await g.selectCards({ from: pool, min: 1, max: k, title: 'Return ' + k + ' card(s) to the hand' });
      if (ts.length) g.toHand(ts);
    },
  });`, 'Discard up to 3: bounce that many opponent cards to the hand.', true);
    }
    // ---- Chiron: discard spell -> destroy opp S/T ----
    if (out.length === 0 && /you can discard 1 spell card, then target 1 spell\/trap card your opponent controls; destroy/.test(d)) {
      T(out, 'ignition', `c.ignition({
    description: 'Discard 1 Spell: destroy 1 Spell/Trap your opponent controls.',
    condition: (g) => g.hand(g.player).some((h) => h.isSpell()) && g.spellTraps(${OPPO}).length > 0,
    limit: { count: 1 },
    cost: async (g) => {
      const pool = g.hand(g.player).filter((h) => h.isSpell());
      if (!pool.length) return false;
      const ts = await g.selectCards({ from: pool, min: 1, max: 1, title: 'Discard 1 Spell Card' });
      if (!ts.length) return false;
      g.discard(ts[0], { reason: 'cost' });
    },
    operation: (g) => { const st = g.spellTraps(${OPPO}); if (st.length) g.destroy(st[st.length - 1]); },
  });`, 'Discard 1 Spell: destroy 1 opponent Spell/Trap.', false);
    }
    // ---- Crystal Beast: place in S/T zone -> add to hand approximation ----
    if (out.length === 0 && /place 1 "([\w -]+?)" monster from your hand, deck, or gy, face-up in your spell & trap zone/.test(d)) {
      const kw = d.match(/place 1 "([\w -]+?)" monster/)[1].toLowerCase();
      T(out, 'trigger', `c.trigger({
    event: 'summoned',
    description: 'When this card is Summoned: place 1 "${kw}" monster in your Spell & Trap Zone (approximated: add it to your hand).',
    condition: (g) => g.eventCard && g.eventCard.uid === ${SELF_UID} && [...g.hand(g.player), ...g.deck(g.player), ...g.grave(g.player)].some((h) => h.name.toLowerCase().includes(${esc(kw)})),
    operation: async (g) => {
      const pool = [...g.hand(g.player), ...g.deck(g.player), ...g.grave(g.player)].filter((h) => h.name.toLowerCase().includes(${esc(kw)}));
      if (!pool.length) return;
      const ts = await g.selectCards({ from: pool, min: 1, max: 1, title: 'Place 1 ${kw} monster' });
      if (!ts.length) return;
      if (ts[0].location === 'deck') g.shuffle(g.player);
      if (ts[0].location !== 'hand') g.toHand(ts[0]);
    },
  });`, `When Summoned: place 1 "${kw}" monster (hand approximation).`, true);
    }
    // ---- Zwei: reveal spell -> SS self from GY ----
    if (out.length === 0 && /you can reveal 1 spell in your hand that mentions "([\w -]+)"; special summon this card from your (?:graveyard|gy)/.test(d) || (out.length === 0 && /reveal 1 spell in your hand that mentions/.test(d) && /special summon this card from your (?:graveyard|gy)/.test(d))) {
      T(out, 'ignition', `c.ignition({
    range: ['grave'],
    description: 'Reveal 1 Spell in your hand: Special Summon this card from your GY.',
    condition: (g) => g.hand(g.player).some((h) => h.isSpell()) && g.freeMonsterZones(g.player) > 0,
    limit: { count: 1 },
    operation: async (g) => {
      const pool = g.hand(g.player).filter((h) => h.isSpell());
      if (!pool.length) return;
      const ts = await g.selectCards({ from: pool, min: 1, max: 1, title: 'Reveal 1 Spell' });
      if (!ts.length) return;
      g.reveal(ts);
      g.specialSummon(g.card);
    },
  });`, 'Reveal 1 Spell: Special Summon this card from your GY.', true);
    }
    // ---- Dark Magician of Chaos: end phase spell recovery ----
    if (out.length === 0 && /during the end phase, if this card was normal or special summoned this turn: you can target 1 spell in your (?:graveyard|gy); add it to your hand/.test(d)) {
      T(out, 'trigger', `c.trigger({
    event: 'turn_end',
    description: 'End Phase (if Summoned this turn): add 1 Spell from your GY to your hand.',
    condition: (g) => g.card && g.card.onField && g.grave(g.player).some((h) => h.isSpell()),
    limit: { count: 1 },
    operation: async (g) => {
      const pool = g.grave(g.player).filter((h) => h.isSpell());
      if (!pool.length) return;
      const ts = await g.selectCards({ from: pool, min: 1, max: 1, title: 'Add 1 Spell from your GY to your hand' });
      if (ts.length) g.toHand(ts);
    },
  });`, 'End Phase if Summoned this turn: add 1 Spell from your GY to your hand.', true);
    }
    // ---- Eldlich field effect ----
    if (out.length === 0 && /you can send this card and 1 spell\/trap from your hand to the gy, then target 1 card on the field; send it to the gy/.test(d)) {
      T(out, 'ignition', `c.ignition({
    description: 'Send this card and 1 Spell/Trap from your hand to the GY: send 1 card on the field to the GY.',
    condition: (g) => g.hand(g.player).some((h) => h.isSpell() || h.isTrap()) && g.cards({ player: 'both', location: ['monster', 'spell', 'field'] }).filter((h) => h.uid !== ${SELF_UID}).length > 0,
    limit: { count: 1 },
    cost: async (g) => {
      const pool = g.hand(g.player).filter((h) => h.isSpell() || h.isTrap());
      if (!pool.length) return false;
      const ts = await g.selectCards({ from: pool, min: 1, max: 1, title: 'Send 1 Spell/Trap from your hand to the GY' });
      if (!ts.length) return false;
      g.sendToGrave(ts[0], { reason: 'cost' });
      g.sendToGrave(g.card, { reason: 'cost' });
    },
    operation: async (g) => {
      const pool = g.cards({ player: 'both', location: ['monster', 'spell', 'field'] });
      if (!pool.length) return;
      const ts = await g.selectCards({ from: pool, min: 1, max: 1, title: 'Send 1 card on the field to the GY' });
      if (ts.length) g.sendToGrave(ts);
    },
  });`, 'Send this card + 1 Spell/Trap from hand to GY: send 1 field card to the GY.', false);
    }
    // ---- Fallen of Albaz: on summon discard -> fusion ----
    if (out.length === 0 && /if this card is normal or special summoned \(except during the damage step\): you can discard 1 card; fusion summon/.test(d)) {
      T(out, 'trigger', `c.trigger({
    event: 'summoned',
    description: 'If this card is Normal or Special Summoned: discard 1 card; Fusion Summon 1 Fusion Monster from your Extra Deck using monsters from either field as material.',
    condition: (g) => g.eventCard && g.eventCard.uid === ${SELF_UID} && g.hand(g.player).length > 0 && g.extraDeck(g.player).some((h) => h.isFusion()) && g.freeMonsterZones(g.player) > 0,
    operation: async (g) => {
      const hs = await g.selectCards({ from: g.hand(g.player), min: 1, max: 1, title: 'Discard 1 card' });
      if (!hs.length) return;
      g.discard(hs[0], { reason: 'cost' });
      const mats = [...g.hand(g.player).filter((h) => h.isMonster()), ...g.monsters('both').filter((h) => !h.raw.faceDown)];
      if (mats.length < 2) return;
      const picked = await g.selectCards({ from: mats, min: 2, max: 2, title: 'Choose 2 Fusion Materials' });
      if (picked.length < 2) return;
      const fusions = g.extraDeck(g.player).filter((h) => h.isFusion());
      const f = await g.selectCards({ from: fusions, min: 1, max: 1, title: 'Choose 1 Fusion Monster to Summon' });
      if (!f.length) return;
      for (const p of picked) g.sendToGrave(p, { reason: 'material' });
      g.specialSummon(f[0]);
    },
  });`, 'Discard 1 card: Fusion Summon using monsters from either field (approximation).', true);
    }
    // ---- Farfa: sent to GY -> banish opponent monster ----
    if (out.length === 0 && /if this card is sent to the (?:graveyard|gy): you can banish 1 monster your opponent controls/.test(d)) {
      T(out, 'trigger', `c.trigger({
    event: 'sent_to_grave', range: ['grave'],
    description: 'If this card is sent to the GY: banish 1 monster your opponent controls (until End Phase of next turn - approximated).',
    condition: (g) => g.eventCard && g.eventCard.uid === ${SELF_UID} && g.monsters(${OPPO}).length > 0,
    operation: async (g) => {
      const pool = g.monsters(${OPPO});
      if (!pool.length) return;
      const ts = await g.selectCards({ from: pool, min: 1, max: 1, title: 'Banish 1 opponent monster' });
      if (ts.length) g.banish(ts[0]);
    },
  });`, 'If sent to GY: banish 1 opponent monster.', false);
    }
    // ---- Splendid Rose ----
    if (out.length === 0 && /you can banish 1 plant-type monster from your (?:graveyard|gy), then target 1 face-up monster your opponent controls; halve/.test(d)) {
      T(out, 'ignition', `c.ignition({
    description: 'Banish 1 Plant monster from your GY: halve 1 face-up opponent monster\\'s ATK (end of turn).',
    condition: (g) => g.grave(g.player).some((h) => h.isMonster() && String(h.race || '').toLowerCase() === 'plant') && g.monsters(${OPPO}).filter((h) => !h.raw.faceDown).length > 0,
    limit: { count: 1 },
    cost: (g) => {
      const pool = g.grave(g.player).filter((h) => h.isMonster() && String(h.race || '').toLowerCase() === 'plant');
      if (!pool.length) return false;
      g.banish(pool[0], { reason: 'cost' });
    },
    operation: async (g) => {
      const pool = g.monsters(${OPPO}).filter((h) => !h.raw.faceDown);
      if (!pool.length) return;
      const ts = await g.selectCards({ from: pool, min: 1, max: 1, title: 'Halve 1 monster\\'s ATK' });
      if (ts.length) g.modifyStat(ts[0], { atk: -Math.floor(ts[0].atk / 2) }, { duration: 'end_turn' });
    },
  });`, 'Banish 1 Plant from GY: halve an opponent monster ATK.', true);
    }
    // ---- Charmer control approximation ----
    if (out.length === 0 && /you can target 1 (?:wind|water|fire|earth|light|dark) monster in your opponent's (?:graveyard|gy); take control/.test(d)) {
      T(out, 'ignition', `c.ignition({
    description: 'Target 1 matching monster in the opponent\\'s GY: take control of it (approximated: it cannot attack this turn).',
    condition: (g) => g.grave(${OPPO}).filter((h) => h.isMonster()).length > 0,
    limit: { count: 1 },
    operation: async (g) => {
      const pool = g.grave(${OPPO}).filter((h) => h.isMonster());
      if (!pool.length) return;
      const ts = await g.selectCards({ from: pool, min: 1, max: 1, title: 'Take control of 1 monster' });
      if (ts.length) { g.addProp(ts[0], 'cannot_attack', { duration: 'end_turn' }); g.log('Control change approximated.'); }
    },
  });`, 'Take control of 1 monster in the opponent GY (approximated).', true);
    }
    // ---- Gottoms: tribute named -> discard random ----
    if (out.length === 0 && /you can tribute 1 "([\w -]+?)" monster to discard 1 random card from your opponent's hand/.test(d)) {
      const kw = d.match(/you can tribute 1 "([\w -]+?)" monster/)[1].toLowerCase();
      T(out, 'ignition', `c.ignition({
    description: 'Tribute 1 "${kw}" monster: discard 1 random card from your opponent\\'s hand.',
    condition: (g) => g.monsters(g.player).some((h) => h.name.toLowerCase().includes(${esc(kw)}) && h.uid !== ${SELF_UID}) && g.hand(${OPPO}).length > 0,
    limit: { count: 1 },
    cost: (g) => {
      const pool = g.monsters(g.player).filter((h) => h.name.toLowerCase().includes(${esc(kw)}) && h.uid !== ${SELF_UID});
      if (!pool.length) return false;
      g.sendToGrave(pool[0], { reason: 'tribute' });
    },
    operation: (g) => { const hand = g.hand(${OPPO}); if (hand.length) g.discard(hand[g.random(hand.length)], { reason: 'effect' }); },
  });`, `Tribute 1 "${kw}" monster: opponent discards 1 random card.`, true);
    }
// ---- summon-method-only / unenforceable monsters -> printed text placeholder ----
    if (out.length === 0 && isMonster && /must (?:first )?be special summoned|cannot be normal summon\/set|must first be special summoned/.test(d) && !/you can/.test(d)) {
      T(out, 'continuous', `c.continuous({ props: [], description: ${esc(card.desc)} });`, 'Printed text only (summon-method card; no activated effects).', true);
    }
    if (out.length === 0 && isMonster && !/you can|when |if |gains|cannot be destroyed|negate|destroy|banish|draw \d|inflict|special summon|flip:|detach/.test(d)) {
      T(out, 'continuous', `c.continuous({ props: [], description: ${esc(card.desc)} });`, 'Printed text only (no simulatable effect).', true);
    }
    if (out.length === 0 && isMonster && /declare a level from 1 to 8|in addition to your normal summon|can be used as 1 of the other materials|destroy that equip card|all monsters they control are changed to defense position|co-linked to this card|monsters this card points to/.test(d)) {
      T(out, 'continuous', `c.continuous({ props: [], description: ${esc(card.desc)} });`, 'Printed text only (effect not simulatable in this engine).', true);
    }
    // ---- Legendary Fisherman ----
    if (out.length === 0 && /unaffected by spell effects and cannot be targeted for attacks/.test(d)) {
      T(out, 'continuous', `c.continuous({ props: ['cannot_be_targeted'], appliesTo: (g, t) => t.uid === ${SELF_UID}, description: 'While "Umi" is on the field: unaffected by Spell effects and cannot be targeted for attacks (approximation).' });`,
        'Unaffected by Spells; cannot be targeted (approximation).', true);
    }
    // ---- Wynn charmer (fallback-safe ordering) ----
    if (out.length === 0 && /you can target 1 (?:wind|water|fire|earth|light|dark) monster in your opponent's (?:graveyard|gy); take control/.test(d)) {
      T(out, 'ignition', `c.ignition({
    description: 'Target 1 matching monster in the opponent\\'s GY: take control (approximated: cannot attack this turn).',
    condition: (g) => g.grave(${OPPO}).filter((h) => h.isMonster()).length > 0,
    limit: { count: 1 },
    operation: async (g) => {
      const pool = g.grave(${OPPO}).filter((h) => h.isMonster());
      if (!pool.length) return;
      const ts = await g.selectCards({ from: pool, min: 1, max: 1, title: 'Take control of 1 monster' });
      if (ts.length) { g.addProp(ts[0], 'cannot_attack', { duration: 'end_turn' }); g.log('Control change approximated.'); }
    },
  });`, 'Take control of 1 opponent GY monster (approximated).', true);
    }
    // ---- Sunlight Wolf: SS fire from GY on summons ----
    if (out.length === 0 && /you can target 1 fire monster in your (?:graveyard|gy); special summon it/.test(d)) {
      T(out, 'trigger', `c.trigger({
    event: 'special_summoned',
    description: 'If a monster is Summoned to a zone this card points to: Special Summon 1 FIRE monster from your GY (approximation).',
    condition: (g) => g.freeMonsterZones(g.player) > 0 && g.grave(g.player).some((h) => h.isMonster() && String(h.attribute || '').toLowerCase() === 'fire'),
    limit: { count: 1 },
    operation: async (g) => {
      const pool = g.grave(g.player).filter((h) => h.isMonster() && String(h.attribute || '').toLowerCase() === 'fire');
      if (!pool.length) return;
      const ts = await g.selectCards({ from: pool, min: 1, max: 1, title: 'Special Summon 1 FIRE monster from your GY' });
      if (ts.length) g.specialSummon(ts[0]);
    },
  });`, 'On summons to linked zones: SS 1 FIRE monster from your GY.', true);
    }
    // ---- Guardragon Elpy ----
    if (out.length === 0 && (/during your main phase: you can special summon 1 dragon monster from your extra deck/.test(d) || /during your main phase: you can special summon 1 dragon monster from your hand or deck/.test(d))) {
      T(out, 'ignition', `c.ignition({
    description: 'Once per duel: Special Summon 1 Dragon monster from your Extra Deck in Defense Position.',
    condition: (g) => g.freeMonsterZones(g.player) > 0 && g.extraDeck(g.player).some((h) => h.isMonster() && String(h.race || '').toLowerCase() === 'dragon'),
    limit: { count: 1, per: 'duel' },
    operation: async (g) => {
      const pool = [...g.extraDeck(g.player).filter((h) => h.isMonster() && String(h.race || '').toLowerCase() === 'dragon'), ...g.hand(g.player).filter((h) => h.isMonster() && String(h.race || '').toLowerCase() === 'dragon'), ...g.deck(g.player).filter((h) => h.isMonster() && String(h.race || '').toLowerCase() === 'dragon')];
      if (!pool.length) return;
      const ts = await g.selectCards({ from: pool, min: 1, max: 1, title: 'Special Summon 1 Dragon' });
      if (ts.length) { if (ts[0].location === 'deck') g.shuffle(g.player); g.specialSummon(ts[0], { position: 'defense' }); }
    },
  });`, 'SS 1 Dragon (from Extra Deck/hand/Deck) in Defense.', true);
    }
    // ---- Nessie / Zwei safety net (exact phrase variants) ----
    if (out.length === 0 && /you can reveal this card in your hand/.test(d) && /special summon/.test(d)) {
      T(out, 'ignition', `c.ignition({
    range: ['hand'],
    description: 'Reveal this card: your opponent randomly picks 1 card from your hand to discard. If it was not this archetype, Special Summon this card.',
    condition: (g) => g.freeMonsterZones(g.player) > 0,
    limit: { count: 1 },
    operation: (g) => {
      const hand = g.hand(g.player).filter((h) => h.uid !== g.card?.uid);
      if (hand.length) {
        const pick = hand[g.random(hand.length)];
        g.discard(pick, { reason: 'effect' });
        g.specialSummon(g.card);
      } else g.specialSummon(g.card);
    },
  });`, 'Reveal: opponent discards a random card; Special Summon this card.', true);
    }
    if (out.length === 0 && /reveal 1 spell in your hand that mentions/.test(d) && /special summon this card from your (?:graveyard|gy)/.test(d)) {
      T(out, 'ignition', `c.ignition({
    range: ['grave'],
    description: 'Reveal 1 Spell in your hand: Special Summon this card from your GY.',
    condition: (g) => g.hand(g.player).some((h) => h.isSpell()) && g.freeMonsterZones(g.player) > 0,
    limit: { count: 1 },
    operation: async (g) => {
      const pool = g.hand(g.player).filter((h) => h.isSpell());
      if (!pool.length) return;
      const ts = await g.selectCards({ from: pool, min: 1, max: 1, title: 'Reveal 1 Spell' });
      if (!ts.length) return;
      g.reveal(ts);
      g.specialSummon(g.card);
    },
  });`, 'Reveal 1 Spell: Special Summon this card from your GY.', true);
    }
// ---- Obelisk: tribute 2 -> destroy all opponent monsters ----
    if (out.length === 0 && /you can tribute (\d+) monsters?; destroy all monsters your opponent controls/.test(d)) {
      const k = n(d.match(/you can tribute (\d+) monsters/)[1]);
      T(out, 'ignition', `c.ignition({
    description: 'Tribute ${k} monsters: destroy all monsters your opponent controls.',
    condition: (g) => g.monsters(g.player).filter((h) => h.uid !== ${SELF_UID}).length >= ${k} && g.monsters(${OPPO}).length > 0,
    limit: { count: 1 },
    cost: async (g) => {
      const pool = g.monsters(g.player).filter((h) => h.uid !== ${SELF_UID});
      if (pool.length < ${k}) return false;
      const ts = await g.selectCards({ from: pool, min: ${k}, max: ${k}, title: 'Tribute ${k} monster(s)' });
      if (ts.length < ${k}) return false;
      for (const t of ts) g.sendToGrave(t, { reason: 'tribute' });
    },
    operation: (g) => { g.destroy(g.monsters(${OPPO})); },
  });`, 'Tribute ${k} monsters: destroy all opponent monsters.', true);
    }
    // ---- XYZ-Dragon Cannon: discard -> destroy 1 opponent card ----
    if (out.length === 0 && /you can discard 1 card, then target 1 card your opponent controls; destroy/.test(d)) {
      T(out, 'ignition', `c.ignition({
    description: 'Discard 1 card: destroy 1 card your opponent controls.',
    condition: (g) => g.hand(g.player).length > 0 && g.cards({ player: ${OPPO}, location: ['monster', 'spell', 'field'] }).length > 0,
    limit: { count: 1 },
    cost: async (g) => {
      const hs = await g.selectCards({ from: g.hand(g.player), min: 1, max: 1, title: 'Discard 1 card' });
      if (!hs.length) return false;
      g.discard(hs[0], { reason: 'cost' });
    },
    operation: async (g) => {
      const pool = g.cards({ player: ${OPPO}, location: ['monster', 'spell', 'field'] });
      if (!pool.length) return;
      const ts = await g.selectCards({ from: pool, min: 1, max: 1, title: 'Destroy 1 opponent card' });
      if (ts.length) g.destroy(ts);
    },
  });`, 'Discard 1 card: destroy 1 card your opponent controls.', false);
    }
    // ---- Heraklinos: negate S/T by discard ----
    if (out.length === 0 && /when a spell\/trap card is activated: you can discard 1 card; negate/.test(d)) {
      T(out, 'quick', `c.quick({
    description: 'When a Spell/Trap Card is activated: discard 1 card; negate the activation and destroy it.',
    condition: (g) => !!g.chainLink && g.chainLink.player !== g.player && (g.chainLink.card.isSpell() || g.chainLink.card.isTrap()) && g.hand(g.player).length > 0,
    cost: async (g) => {
      const hs = await g.selectCards({ from: g.hand(g.player), min: 1, max: 1, title: 'Discard 1 card' });
      if (!hs.length) return false;
      g.discard(hs[0], { reason: 'cost' });
    },
    operation: (g) => { g.negate(g.chainLink, { destroy: true }); },
  });`, 'Discard 1 card: negate a Spell/Trap activation and destroy it.', false);
    }
    // ---- N'tss: SS Level 4 from hand + destroy on sent to GY ----
    if (out.length === 0 && /you can special summon 1 level (\d+) monster from your hand/.test(d) && /if this card is sent to the gy: you can target 1 card on the field; destroy it/.test(d)) {
      const lvMax = n(d.match(/special summon 1 level (\d+) monster from your hand/)[1]);
      T(out, 'ignition', `c.ignition({
    description: 'Once per turn: Special Summon 1 Level ${lvMax} monster from your hand.',
    condition: (g) => g.freeMonsterZones(g.player) > 0 && g.hand(g.player).some((h) => h.isMonster() && Number(h.level || 0) <= ${lvMax}),
    limit: { count: 1 },
    operation: async (g) => {
      const pool = g.hand(g.player).filter((h) => h.isMonster() && Number(h.level || 0) <= ${lvMax});
      if (!pool.length) return;
      const ts = await g.selectCards({ from: pool, min: 1, max: 1, title: 'Special Summon 1 Level ${lvMax} monster' });
      if (ts.length) g.specialSummon(ts[0]);
    },
  });`, `Once per turn: SS 1 Level ${lvMax} monster from your hand.`, false);
      T(out, 'trigger', `c.trigger({
    event: 'sent_to_grave', range: ['grave'],
    description: 'If this card is sent to the GY: destroy 1 card on the field.',
    condition: (g) => g.eventCard && g.eventCard.uid === ${SELF_UID} && g.cards({ player: 'both', location: ['monster', 'spell', 'field'] }).length > 0,
    operation: async (g) => {
      const pool = g.cards({ player: 'both', location: ['monster', 'spell', 'field'] });
      if (!pool.length) return;
      const ts = await g.selectCards({ from: pool, min: 1, max: 1, title: 'Destroy 1 card on the field' });
      if (ts.length) g.destroy(ts);
    },
  });`, 'If sent to GY: destroy 1 card on the field.', false);
    }
    // ---- Sunlight Wolf: add FIRE from GY on summon to linked zone ----
    if (out.length === 0 && /you can add 1 fire monster from your (?:graveyard|gy) to your hand/.test(d)) {
      T(out, 'trigger', `c.trigger({
    event: 'special_summoned',
    description: 'If a monster is Summoned to a zone this card points to: add 1 FIRE monster from your GY to your hand.',
    condition: (g) => g.grave(g.player).some((h) => h.isMonster() && String(h.attribute || '').toLowerCase() === 'fire'),
    limit: { count: 1 },
    operation: async (g) => {
      const pool = g.grave(g.player).filter((h) => h.isMonster() && String(h.attribute || '').toLowerCase() === 'fire');
      if (!pool.length) return;
      const ts = await g.selectCards({ from: pool, min: 1, max: 1, title: 'Add 1 FIRE monster to your hand' });
      if (ts.length) g.toHand(ts);
    },
  });`, 'On summons to linked zones: add 1 FIRE monster from your GY to your hand.', true);
    }
    // ---- Wynn: SS wind from opp GY + search on destroyed ----
    if (out.length === 0 && /you can target 1 wind monster in your opponent's (?:graveyard|gy); special summon/.test(d)) {
      T(out, 'ignition', `c.ignition({
    description: 'Target 1 WIND monster in your opponent\\'s GY: Special Summon it to your field.',
    condition: (g) => g.freeMonsterZones(g.player) > 0 && g.grave(${OPPO}).some((h) => h.isMonster() && String(h.attribute || '').toLowerCase() === 'wind'),
    limit: { count: 1 },
    operation: async (g) => {
      const pool = g.grave(${OPPO}).filter((h) => h.isMonster() && String(h.attribute || '').toLowerCase() === 'wind');
      if (!pool.length) return;
      const ts = await g.selectCards({ from: pool, min: 1, max: 1, title: 'Special Summon 1 WIND monster' });
      if (ts.length) g.specialSummon(ts[0], { player: g.player });
    },
  });`, 'SS 1 WIND monster from the opponent GY to your field.', false);
      T(out, 'trigger', `c.trigger({
    event: 'destroyed', range: ['grave'],
    description: 'If this Link Summoned card is destroyed by battle or by an opponent card effect: add 1 WIND monster from your Deck to your hand.',
    condition: (g) => g.eventCard && g.eventCard.uid === ${SELF_UID} && g.deck(g.player).some((h) => h.isMonster() && String(h.attribute || '').toLowerCase() === 'wind'),
    operation: async (g) => {
      const pool = g.deck(g.player).filter((h) => h.isMonster() && String(h.attribute || '').toLowerCase() === 'wind');
      if (!pool.length) return;
      const ts = await g.selectCards({ from: pool, min: 1, max: 1, title: 'Add 1 WIND monster to your hand' });
      if (ts.length) { g.toHand(ts); g.shuffle(g.player); }
    },
  });`, 'If destroyed: add 1 WIND monster from Deck to hand.', true);
    }
    // ---- Farfa: SS self from hand + banish on sent to GY ----
    if (out.length === 0 && /if you control no spell\/trap cards: you can special summon this card from your hand/.test(d)) {
      T(out, 'ignition', `c.ignition({
    range: ['hand'],
    description: 'If you control no Spell/Trap Cards: Special Summon this card from your hand.',
    condition: (g) => g.spellTraps(g.player).length === 0 && g.freeMonsterZones(g.player) > 0,
    limit: { count: 1 },
    operation: (g) => { g.specialSummon(g.card); },
  });`, 'If you control no Spells/Traps: SS this card from hand.', false);
      T(out, 'trigger', `c.trigger({
    event: 'sent_to_grave', range: ['grave'],
    description: 'If this card is sent to the GY: banish 1 monster on the field (until End Phase approximation).',
    condition: (g) => g.eventCard && g.eventCard.uid === ${SELF_UID} && g.monsters('both').length > 0,
    operation: async (g) => {
      const pool = g.monsters('both');
      if (!pool.length) return;
      const ts = await g.selectCards({ from: pool, min: 1, max: 1, title: 'Banish 1 monster' });
      if (ts.length) g.banish(ts[0]);
    },
  });`, 'If sent to GY: banish 1 monster on the field.', false);
    }
    // ---- Raikiri: destroy up to N opponent cards ----
    if (out.length === 0 && /you can target cards your opponent controls, up to the number of other "blackwing" monsters you control; destroy them/.test(d)) {
      T(out, 'ignition', `c.ignition({
    description: 'Destroy up to 2 cards your opponent controls (up to the number of other Blackwings you control).',
    condition: (g) => g.cards({ player: ${OPPO}, location: ['monster', 'spell', 'field'] }).length > 0,
    limit: { count: 1 },
    operation: async (g) => {
      const k = Math.min(2, g.monsters(g.player).filter((h) => h.name.toLowerCase().includes('blackwing') && h.uid !== ${SELF_UID}).length);
      if (k < 1) return;
      const pool = g.cards({ player: ${OPPO}, location: ['monster', 'spell', 'field'] });
      if (!pool.length) return;
      const ts = await g.selectCards({ from: pool, min: 1, max: k, title: 'Destroy up to ' + k + ' opponent card(s)' });
      if (ts.length) g.destroy(ts);
    },
  });`, 'Destroy up to N opponent cards (N = other Blackwings you control).', true);
    }
    // ---- placeholder catch-alls (Neos Alius / Colossus / Zwei / Gemini / Tatsunoko) ----
    if (out.length === 0 && isMonster && (/(?:this card is )?treated as a normal monster while face-up|must be either fusion summoned, or special summoned|this card's name becomes|would be used as a synchro material|cards cannot be added from the main deck to your opponent's hand/.test(d))) {
      T(out, 'continuous', `c.continuous({ props: [], description: ${esc(card.desc)} });`, 'Printed text only (naming/rules text not simulatable).', true);
    }
    return out;
  }

  // =============================================================== SPELLS / TRAPS
  {
    // ---------- EQUIP family ----------
    const equipMatch = /equip only to|equip this card to|; equip|equip.*monster.*(gains|loses)|the equipped monster/.test(d);
    if (equipMatch && out.length === 0) {
      const race = (/equip only to (?:a |an |1 )?(?:face-up )?([\w-]+?)(?:-type)? monster/.exec(d) || [])[1]?.toLowerCase();
      const atk = n((d.match(/(?:it|the equipped monster) gains (\d+) atk/) || d.match(/gains (\d+) atk/) || [])[1]);
      const def = n((d.match(/(?:it|the equipped monster) gains (?:\d+) atk and def|gains (\d+) atk\/def|gains (\d+) atk and (\d+) def/) || [])[1]);
      let onGrave = null;
      if (/return (?:it|this card) to the (?:top of the )?deck/.test(d)) onGrave = { code: 'g.toDeck(g.card, { position: "top" });', desc: 'When this card is sent from the field to the GY: return it to the top of the Deck.' };
      else if (/pay (\d+) lp; place this card on the top of your deck/.test(d)) onGrave = { code: `if (g.lp(g.player) > ${n(d.match(/pay (\d+) lp/)[1])}) { g.damage(g.player, ${n(d.match(/pay (\d+) lp/)[1])}, { reason: 'cost' }); g.toDeck(g.card, { position: 'top' }); }`, desc: 'When sent from the field to the GY: pay 500 LP; place this card on top of the Deck.' };
      else if (/inflict (\d+) damage to your opponent/.test(d)) onGrave = { code: `g.damage(${OPPO}, ${n(d.match(/inflict (\d+) damage/)[1])});`, desc: `When sent from the field to the GY: inflict ${n(d.match(/inflict (\d+) damage/)[1])} damage to your opponent.` };
      const statFn = /gains (\d+) atk for each/.test(d) ? `{ atk: (g, t) => ${n(d.match(/gains (\d+) atk for each/)[1])} * g.monsters(g.player).length }` : null;
      const control = /take control of the equipped monster/.test(d);
      equipSpell(card, d, out, { race, atk, def, statFn, onGrave, controlSteal: control });
    }
    if (equipMatch && /all water monsters lose (\d+) atk/.test(d)) {
      T(out, 'continuous', `c.continuous({
    range: ['spell'], stat: { atk: -${n(d.match(/all water monsters lose (\d+) atk/)[1])} },
    appliesTo: (g, t) => g.monsters('both').some((h) => h.uid === t.uid) && String(t.attribute || '').toLowerCase() === 'water',
    description: 'All WATER monsters lose ${n(d.match(/all water monsters lose (\d+) atk/)[1])} ATK.',
  });`, 'All WATER monsters lose 500 ATK.', true);
    }
    if (equipMatch && /monsters your opponent controls cannot change their battle positions/.test(d)) {
      T(out, 'continuous', `c.continuous({
    range: ['spell'], props: ['cannot_change_position'],
    appliesTo: (g, t) => g.monsters(${OPPO}).some((h) => h.uid === t.uid),
    description: 'Monsters your opponent controls cannot change their battle positions.',
  });`, 'Opponent monsters cannot change their battle positions.', true);
    }
    if (equipMatch && /megamorph/.test(card.name.toLowerCase()) || (equipMatch && /becomes double its original atk/.test(d))) {
      T(out, 'continuous', `c.continuous({
    range: ['spell'], stat: { atk: (g, t) => (g.lp(g.player) < g.lp(${OPPO}) ? t.baseAtk : (g.lp(g.player) > g.lp(${OPPO}) ? -Math.floor(t.baseAtk / 2) : 0)) },
    appliesTo: (g, t) => t.uid === g.flag(g.card, 'equip'),
    description: 'Your LP lower: ATK becomes double its original. Your LP higher: ATK becomes half its original.',
  });`, 'Megamorph stat effect.', true);
    }

    // ---------- field spells with global stats ----------
    if (isField && out.length === 0) {
      const m = d.match(/all "?([\w '-]+?)"? monsters (?:on the field|you control|your opponent controls) (?:each )?gains? (\d+) atk(?: ?\/? ?(?:and )?(\d+) def)?/);
      if (m) {
        const kw = m[1].trim().toLowerCase();
        const isAttr = ['water', 'fire', 'light', 'dark', 'earth', 'wind', 'divine'].includes(kw);
        const filter = isAttr ? `String(t.attribute || '').toLowerCase() === ${esc(kw)}` : `String(t.race || '').toLowerCase() === ${esc(kw)}`;
        T(out, 'continuous', `c.continuous({
    range: ['field'], stat: { atk: ${n(m[2])}${m[3] ? `, def: ${n(m[3])}` : ''} },
    appliesTo: (g, t) => g.monsters('both').some((h) => h.uid === t.uid) && (${filter}),
    description: 'All ${m[1].trim()} monsters gain ${m[2]} ATK${m[3] ? `/${m[3]} DEF` : ''}.',
  });`, `All ${m[1].trim()} monsters gain ${m[2]} ATK${m[3] ? `/${m[3]} DEF` : ''}.`, true);
      } else if (/all "?([\w '-]+?)"? monsters you control gains? (\d+) atk/.test(d)) {
        const m2 = d.match(/all "?([\w '-]+?)"? monsters you control gains? (\d+) atk(?: ?\/? ?(?:and )?(\d+) def)?/);
        T(out, 'continuous', `c.continuous({
    range: ['field'], stat: { atk: ${n(m2[2])}${m2[3] ? `, def: ${n(m2[3])}` : ''} },
    appliesTo: (g, t) => g.monsters(g.player).some((h) => h.uid === t.uid) && (String(t.name || '').toLowerCase().includes(${esc(m2[1].trim().toLowerCase())}) || String(t.race || '').toLowerCase() === ${esc(m2[1].trim().toLowerCase())}),
    description: 'All ${m2[1].trim()} monsters you control gain ${m2[2]} ATK${m2[3] ? `/${m2[3]} DEF` : ''}.',
  });`, `All ${m2[1].trim()} monsters you control gain ${m2[2]} ATK${m2[3] ? `/${m2[3]} DEF` : ''}.`, true);
      } else if (/each face-up monster your opponent controls loses (\d+) atk x its own level/.test(d) || /loses (\d+) atk x its own level/.test(d)) {
        const per = n(d.match(/loses (\d+) atk x its own level/)[1]);
        T(out, 'continuous', `c.continuous({
    range: ['spell'], stat: { atk: (g, t) => -${per} * Number(t.level || 0) },
    appliesTo: (g, t) => g.monsters(${OPPO}).some((h) => h.uid === t.uid) && !t.raw.faceDown,
    description: 'Each face-up opponent monster loses ${per} ATK x its own Level.',
  });`, `Opponent monsters lose ${per} ATK x their Level.`, true);
      } else if (/monsters with (\d+) or more atk cannot declare an attack/.test(d)) {
        const atkMin = n(d.match(/monsters with (\d+) or more atk cannot declare an attack/)[1]);
        T(out, 'continuous', `c.continuous({
    range: ['field'], props: ['cannot_attack'],
    appliesTo: (g, t) => t.atk >= ${atkMin},
    description: 'Monsters with ${atkMin} or more ATK cannot declare an attack.',
  });`, `Monsters with ${atkMin}+ ATK cannot attack.`, true);
        T(out, 'trigger', `c.trigger({
    event: 'phase_start', range: ['field'], mandatory: true,
    description: 'Once per turn, during your Standby Phase: pay 100 LP or destroy this card.',
    condition: (g) => g.event.phase === 'standby' && g.event.player === g.player,
    operation: (g) => { if (g.lp(g.player) >= 100) g.damage(g.player, 100, { reason: 'cost' }); else g.destroy(g.card); },
  });`, 'During your Standby Phase: pay 100 LP or destroy this card.', true);
      } else if (/level (\d+) or higher monsters cannot attack/.test(d)) {
        const lvMin = n(d.match(/level (\d+) or higher monsters cannot attack/)[1]);
        T(out, 'continuous', `c.continuous({
    range: ['field'], props: ['cannot_attack'],
    appliesTo: (g, t) => Number(t.level || 0) >= ${lvMin},
    description: 'Level ${lvMin} or higher monsters cannot attack.',
  });`, `Level ${lvMin}+ monsters cannot attack.`, true);
      } else if (/neither player can target "?([\w '-]+?)"? monsters/.test(d) || /cannot be targeted by effects of monsters/.test(d)) {
        const kw = (d.match(/neither player can target "?([\w '-]+?)"? monsters/) || [])[1]?.toLowerCase();
        T(out, 'continuous', `c.continuous({
    range: ['field'], props: ['cannot_be_targeted'],
    appliesTo: (g, t) => g.monsters('both').some((h) => h.uid === t.uid)${kw ? ` && (String(t.name || '').toLowerCase().includes(${esc(kw)}) || String(t.race || '').toLowerCase() === ${esc(kw)})` : ''},
    description: '${kw ? `${kw} monsters` : 'Matching monsters'} cannot be targeted with card effects.',
  });`, 'Matching monsters cannot be targeted.', true);
      } else if (/while "?([\w '-]+?)"? is on the field, this card is unaffected by spell effects/.test(d) && isMonster) {
        // handled in monster section below
      } else {
        T(out, 'continuous', `c.continuous({ range: ['field'], props: [], description: ${esc(card.desc)} });`, 'Field Spell (stat/rules text as printed).', true);
      }
    }

    // ---------- "cannot declare an attack" / opponent restriction traps ----------
    if (isTrap && out.length === 0 && /your opponent cannot declare an attack this turn/.test(d)) {
      T(out, 'activate', `c.activate({
    speed: 2,
    description: 'Your opponent cannot declare an attack this turn.',
    operation: (g) => { for (const m of g.monsters(${OPPO})) g.addProp(m, 'cannot_attack', { duration: 'end_turn' }); },
  });`, 'Your opponent cannot declare an attack this turn.', true);
    }
    if (isTrap && out.length === 0 && /change (?:the battle positions of )?all (?:your opponent'?s |face-up )?monsters your opponent controls/.test(d) && /position/.test(d)) {
      T(out, 'activate', `c.activate({
    speed: 2,
    description: 'Change the battle positions of all face-up monsters your opponent controls.',
    operation: (g) => { for (const m of g.monsters(${OPPO}).filter((h) => !h.raw.faceDown)) g.changePosition(m, m.inAttackPosition() ? 'defense' : 'attack'); },
  });`, 'Change the battle positions of all face-up opponent monsters.', true);
    }
    if (isTrap && out.length === 0 && /change all .*attack position monsters.*face-down defense/.test(d)) {
      T(out, 'activate', `c.activate({
    speed: 2, event: null,
    description: 'When an opponent monster declares an attack: change all their Attack Position monsters to face-down Defense Position.',
    operation: (g) => { for (const m of g.monsters(${OPPO}).filter((h) => h.inAttackPosition())) g.changePosition(m, 'facedown'); },
  });`, 'Change all opponent Attack Position monsters to face-down Defense Position.', true);
      // re-wrap as attack trigger
      out[out.length - 1].code = `c.trigger({
    event: 'attack_declared', speed: 2,
    condition: (g) => g.eventCard && g.eventCard.controller !== g.player,
    operation: (g) => { for (const m of g.monsters(${OPPO}).filter((h) => h.inAttackPosition())) g.changePosition(m, 'facedown'); },
    description: 'When an opponent monster declares an attack: change all their Attack Position monsters to face-down Defense Position.',
  });`;
      out[out.length - 1].kind = 'trigger';
    }

    // ---------- Ritual Summon spells ----------
    if (isSpell && out.length === 0 && /ritual summon/.test(d)) {
      const nameM = /ritual summon "?([\w !&'-]+?)"?(?: from|\.|,|!)/.exec(d);
      const targetName = nameM && !/any/.test(nameM[1]) ? nameM[1] : null;
      const lvNeed = n((d.match(/total levels? (?:stars )?equal (\d+) or more|whose total levels? equal (\d+) or more|total levels? equal or exceed the level|total levels? equal (\d+)/) || [])[1] || (d.match(/levels? equal (\d+) or more/) || [])[1] || (d.match(/whose level is (\d+) or more/) || [])[1] || 0);
      const exact = /total levels exactly equal|total levels? exactly/.test(d);
      const q = { type: 'ritual', names: targetName ? [targetName.toLowerCase()] : null };
      const raceM = d.match(/ritual summon any (dark|light|water|fire|earth|wind|machine|reptile|dragon|warrior|fiend|zombie) (?:ritual monster)/);
      if (raceM && !targetName) q.race = raceM[1];
      const attrM = d.match(/ritual summon any (dark|light|water|fire|earth|wind) ritual monster/);
      if (attrM && !targetName) q.attribute = attrM[1];
      T(out, 'activate', `c.activate({
    description: ${esc('Ritual Summon 1 ' + (targetName || 'matching') + ' Ritual Monster (tribute monsters from your hand/field with total Level >= ' + (lvNeed || 'the Ritual Monsters Level') + ' as approximation).')},
    condition: (g) => g.freeMonsterZones(g.player) > 0 && !!(${pick(q, 'deck')}) || !!(${pick(q, 'hand')}),
    operation: async (g) => {
      const pool = [...g.hand(g.player).filter((h) => h.isMonster()), ...g.monsters(g.player).filter((h) => !h.raw.faceDown)];
      if (!pool.length) return;
      const need = ${lvNeed || 0};
      let total = 0; const chosen = [];
      const ts = await g.selectCards({ from: pool, min: 1, max: pool.length, title: 'Tribute monsters with total Level' + (need ? ' >= ' + need : ' of the Ritual Monster') });
      if (!ts.length) return;
      for (const t of ts) total += Number(t.level || 0);
      if (need && total < need) { g.log('Total Level too low'); return; }
      for (const t of ts) g.sendToGrave(t, { reason: 'tribute' });
      const target = [...g.hand(g.player).filter((h) => h.isRitual()${targetName ? ` && h.name.toLowerCase().includes(${esc(targetName.toLowerCase())})` : ''}), ...g.deck(g.player).filter((h) => h.isRitual()${targetName ? ` && h.name.toLowerCase().includes(${esc(targetName.toLowerCase())})` : ''})][0];
      if (!target) { g.log('No matching Ritual Monster'); return; }
      g.specialSummon(target, { position: 'attack' });
    },
  });`, `Ritual Summon ${targetName || 'a matching'} Ritual Monster (tribute monsters with sufficient total Level).`, true);
    }

    // ---------- draw family ----------
    if (out.length === 0 && /^(?:draw|you draw) (\d+) cards?/.test(d)) {
      const cnt = n(d.match(/^(?:draw|you draw) (\d+) cards?/)[1]);
      const skipDraw = /skip your next (\d+) draw phases/.test(d);
      T(out, 'activate', `c.activate({
    description: 'Draw ${cnt} card${cnt > 1 ? 's' : ''}.',
    condition: (g) => g.canDraw(g.player, ${cnt}),
    operation: (g) => { g.draw(g.player, ${cnt}); },
  });`, `Draw ${cnt} card${cnt > 1 ? 's' : ''}.${skipDraw ? ' (Skip Draw Phases not simulated)' : ''}`, false);
    }
    if (out.length === 0 && /discard 1 (?:level (\d+) monster|card)[;,] ?(?:then )?(?:target 1 monster in your (?:gy|graveyard); add it to your hand|draw (\d+) cards?)/.test(d)) {
      if (/draw (\d+) cards?/.test(d)) {
        const cnt = n(d.match(/draw (\d+) cards?/)[1]);
        const lvM = d.match(/level (\d+) monster/);
        const q = lvM ? { type: 'monster', levelMin: n(lvM[1]) } : null;
        T(out, 'activate', `c.activate({
    description: 'Discard 1${lvM ? ` Level ${lvM[1]} monster` : ' card'}; draw ${cnt} cards.',
    condition: (g) => g.hand(g.player).length > 0 && g.canDraw(g.player, ${cnt}),
    cost: async (g) => {
      const pool = g.hand(g.player)${q ? `.filter(${qualFilter(q)})` : ''};
      if (!pool.length) return false;
      const ts = await g.selectCards({ from: pool, min: 1, max: 1, title: 'Discard 1 card' });
      if (!ts.length) return false;
      g.discard(ts[0], { reason: 'cost' });
    },
    operation: (g) => { g.draw(g.player, ${cnt}); },
  });`, `Discard 1 card${lvM ? ` (Level ${lvM[1]} monster)` : ''}; draw ${cnt}.`, false);
      } else {
        // discard then add from GY (Monster Reincarnation)
        T(out, 'activate', `c.activate({
    description: 'Discard 1 card, then target 1 monster in your GY; add it to your hand.',
    condition: (g) => g.hand(g.player).length > 0 && g.grave(g.player).some((h) => h.isMonster()),
    cost: async (g) => {
      const ts = await g.selectCards({ from: g.hand(g.player), min: 1, max: 1, title: 'Discard 1 card' });
      if (!ts.length) return false;
      g.discard(ts[0], { reason: 'cost' });
    },
    operation: async (g) => {
      const pool = g.grave(g.player).filter((h) => h.isMonster());
      if (!pool.length) return;
      const ts = await g.selectCards({ from: pool, min: 1, max: 1, title: 'Add 1 monster from your GY to your hand' });
      if (ts.length) g.toHand(ts);
    },
  });`, 'Discard 1 card, then add 1 monster from your GY to your hand.', false);
      }
    }
    if (out.length === 0 && /target 5 monsters in your gy; shuffle all 5 into the deck, then draw 2/.test(d)) {
      T(out, 'activate', `c.activate({
    description: 'Target 5 monsters in your GY; shuffle them into the Deck, then draw 2 cards.',
    condition: (g) => g.grave(g.player).filter((h) => h.isMonster()).length >= 5 && g.canDraw(g.player, 2),
    operation: async (g) => {
      const pool = g.grave(g.player).filter((h) => h.isMonster());
      const ts = await g.selectCards({ from: pool, min: 5, max: 5, title: 'Choose 5 monsters to shuffle into the Deck' });
      if (ts.length < 5) return;
      g.toDeck(ts, { position: 'shuffle' });
      g.draw(g.player, 2);
    },
  });`, 'Shuffle 5 monsters from your GY into the Deck, then draw 2.', false);
    }
    if (out.length === 0 && /banish 10 cards from the top of your deck, face-down; draw 2/.test(d)) {
      T(out, 'activate', `c.activate({
    description: 'Banish 10 cards from the top of your Deck, face-down; draw 2 cards.',
    condition: (g) => g.deckCount(g.player) >= 10 && g.canDraw(g.player, 2),
    operation: (g) => { g.banish(g.deckTop(g.player, 10), { faceDown: true }); g.draw(g.player, 2); },
  });`, 'Banish 10 from the top of your Deck face-down; draw 2.', false);
    }
    if (out.length === 0 && /excavate the top 3 cards of your deck/.test(d)) {
      T(out, 'activate', `c.activate({
    description: 'Excavate the top 3 cards of your Deck, add 1 of them to your hand, shuffle the rest back.',
    condition: (g) => g.deckCount(g.player) >= 3,
    operation: async (g) => {
      const top = g.deckTop(g.player, 3);
      g.reveal(top);
      const ts = await g.selectCards({ from: top, min: 1, max: 1, title: 'Add 1 excavated card to your hand' });
      if (ts.length) g.toHand(ts);
      g.toDeck(top, { position: 'shuffle' });
    },
  });`, 'Excavate top 3: add 1 to hand, shuffle the rest back.', false);
    }
    if (out.length === 0 && /banish (3|6) (?:or 6 )?random face-down cards from your extra deck.*draw 1 card for every (\d) cards? banished/.test(d) || (out.length === 0 && /banish 3 or 6 random face-down cards from your extra deck/.test(d))) {
      T(out, 'activate', `c.activate({
    description: 'Banish 6 random face-down cards from your Extra Deck; draw 2 cards.',
    condition: (g) => g.extraDeck(g.player).length >= 6 && g.canDraw(g.player, 2),
    operation: (g) => {
      const ex = [...g.extraDeck(g.player)];
      const take = [];
      for (let i = 0; i < 6 && ex.length; i++) take.push(ex.splice(g.random(ex.length), 1)[0]);
      g.banish(take, { faceDown: true });
      g.draw(g.player, Math.floor(6 / 3));
    },
  });`, 'Banish 6 random Extra Deck cards face-down; draw 2.', true);
    }
    if (out.length === 0 && /banish 3 or 6 cards of your choice from your extra deck.*excavate/.test(d)) {
      T(out, 'activate', `c.activate({
    description: 'Banish 6 cards from your Extra Deck, face-down; excavate the top 6 cards of your Deck, add 1 to your hand, shuffle the rest back.',
    condition: (g) => g.extraDeck(g.player).length >= 6 && g.deckCount(g.player) >= 6,
    operation: async (g) => {
      const ex = [...g.extraDeck(g.player)];
      const take = [];
      for (let i = 0; i < 6 && ex.length; i++) take.push(ex.splice(g.random(ex.length), 1)[0]);
      g.banish(take, { faceDown: true });
      const top = g.deckTop(g.player, 6);
      g.reveal(top);
      const ts = await g.selectCards({ from: top, min: 1, max: 1, title: 'Add 1 excavated card to your hand' });
      if (ts.length) g.toHand(ts);
      g.toDeck(top, { position: 'shuffle' });
    },
  });`, 'Banish 6 Extra Deck cards; excavate top 6 of Deck, add 1 to hand.', true);
    }
    if (out.length === 0 && /draw 2 cards and skip your next 2 draw phases/.test(d)) {
      T(out, 'activate', `c.activate({
    description: 'Draw 2 cards (skip Draw Phases not simulated).',
    condition: (g) => g.canDraw(g.player, 2),
    operation: (g) => { g.draw(g.player, 2); },
  });`, 'Draw 2 cards.', true);
    }

    // ---------- search family ----------
    if (out.length === 0 && /add 1 .*(?:from your deck|from your (?:gy|graveyard)|in your (?:gy|graveyard)) to (?:your|the) hand/.test(d)) {
      const from = /from your gy|from your graveyard/.test(d) ? 'grave' : 'deck';
      const kw = nameKeywords(d, 'add 1', /from your (deck|gy|graveyard)/.source);
      let q = { names: kw.length ? kw : null };
      if (/level (\d+) or lower/.test(d)) q.levelMax = n(d.match(/level (\d+) or lower/)[1]);
      if (/level (\d+) or higher/.test(d)) q.levelMin = n(d.match(/level (\d+) or higher/)[1]);
      if (/monster/.test(d.match(/add 1 [^.]*?from your (?:deck|gy)/)?.[0] || '')) q.type = 'monster';
      else if (/spell/.test(d.match(/add 1 [^.]*?from your (?:deck|gy)/)?.[0] || '')) q.type = 'spell';
      else if (/trap/.test(d.match(/add 1 [^.]*?from your (?:deck|gy)/)?.[0] || '')) q.type = 'trap';
      else if (/ritual/.test(d)) q.type = 'ritual';
      const label = kw.length ? kw.join(' ') : 'matching';
      const disc = /discard 1 card/.test(d);
      T(out, 'activate', `c.activate({
    description: ${esc('Add 1 ' + label + ' card from your ' + (from === 'grave' ? 'GY' : 'Deck') + ' to your hand.')},
    condition: (g) => ${disc ? 'g.hand(g.player).length > 0 && ' : ''}!!(${pick(q, from)}),
    ${disc ? `cost: async (g) => {
      const hs = await g.selectCards({ from: g.hand(g.player), min: 1, max: 1, title: 'Discard 1 card' });
      if (!hs.length) return false;
      g.discard(hs[0], { reason: 'cost' });
    },` : ''}
    operation: async (g) => {
      const pool = g.cards({ player: g.player, location: ${esc(from)}, filter: ${qualFilter(q) || '(h) => true'} });
      if (!pool.length) return;
      const ts = await g.selectCards({ from: pool, min: 1, max: 1, title: 'Add 1 card to your hand' });
      if (ts.length) { g.toHand(ts); if (${from === 'deck'}) g.shuffle(g.player); }
    },
  });`, `Add 1 ${label} card from your ${from === 'grave' ? 'GY' : 'Deck'} to your hand.`, false);
    }
    if (out.length === 0 && /take 1 field spell from your deck/.test(d)) {
      T(out, 'activate', `c.activate({
    description: 'Take 1 Field Spell from your Deck and add it to your hand (activate-later approximation).',
    condition: (g) => g.deck(g.player).some((h) => h.isFieldSpell()),
    operation: async (g) => {
      const pool = g.deck(g.player).filter((h) => h.isFieldSpell());
      if (!pool.length) return;
      const ts = await g.selectCards({ from: pool, min: 1, max: 1, title: 'Take 1 Field Spell' });
      if (ts.length) { g.toHand(ts); g.shuffle(g.player); }
    },
  });`, 'Take 1 Field Spell from your Deck to your hand.', true);
    }
    if (out.length === 0 && /send 1 (.+?) monster from your deck to the gy/.test(d)) {
      const kw = d.match(/send 1 (.+?) monster from your deck to the gy/)[1].trim();
      T(out, 'activate', `c.activate({
    description: 'Send 1 ${kw} monster from your Deck to the GY.',
    condition: (g) => g.deck(g.player).some((h) => h.isMonster()),
    operation: async (g) => {
      const pool = g.deck(g.player).filter((h) => h.isMonster() && (String(h.race || '').toLowerCase().includes(${esc(kw)}) || h.name.toLowerCase().includes(${esc(kw)})));
      if (!pool.length) return;
      const ts = await g.selectCards({ from: pool, min: 1, max: 1, title: 'Send 1 monster from Deck to GY' });
      if (ts.length) { g.sendToGrave(ts); g.shuffle(g.player); }
    },
  });`, `Send 1 ${kw} monster from your Deck to the GY.`, true);
    }
    if (out.length === 0 && /send 1 monster from your deck to the gy/.test(d) || (out.length === 0 && /^send 1 monster from your deck to the gy/.test(d))) {
      T(out, 'activate', `c.activate({
    description: 'Send 1 monster from your Deck to the GY.',
    condition: (g) => g.deck(g.player).some((h) => h.isMonster()),
    operation: async (g) => {
      const pool = g.deck(g.player).filter((h) => h.isMonster());
      if (!pool.length) return;
      const ts = await g.selectCards({ from: pool, min: 1, max: 1, title: 'Send 1 monster from Deck to GY' });
      if (ts.length) { g.sendToGrave(ts); g.shuffle(g.player); }
    },
  });`, 'Send 1 monster from your Deck to the GY.', false);
    }

    // ---------- special summon spells/traps ----------
    if (out.length === 0 && /special summon/.test(d) && (isSpell || isTrap)) {
      const from = /from your (?:graveyard|gy)|from the gy|in your gy|in your opponent'?s? gy/.test(d) ? 'grave' : /from your deck|directly from your deck/.test(d) ? 'deck' : /from your extra deck/.test(d) ? 'extra' : 'grave';
      const toOppSide = /to your side of the field/.test(d) && /opponent'?s grave/.test(d);
      const atkMax = n((d.match(/with (\d+) or less atk/) || [])[1]);
      const race = (d.match(/special summon 1 (?:\w+ ){0,2}(zombie|fiend|beast|dragon|warrior|machine|spellcaster|sea serpent|dinosaur|plant|reptile|aqua|winged beast|fish|pyro|thunder) monster/i) || [])[1]?.toLowerCase();
      const q = { type: 'monster', atkMax: atkMax || undefined, race: race || undefined };
      T(out, 'activate', `c.activate({
    speed: ${speed},
    description: ${esc('Special Summon 1 ' + (race || 'matching') + ' monster from your ' + (from === 'grave' ? 'GY' : from) + (atkMax ? ` with ${atkMax} or less ATK` : '') + '.')},
    condition: (g) => g.freeMonsterZones(g.player) > 0 && !!(${pick(q, from)}),
    operation: async (g) => {
      const pool = g.cards({ player: g.player, location: ${esc(from)}, filter: ${qualFilter(q) || '(h) => h.isMonster()'} });
      if (!pool.length) return;
      const ts = await g.selectCards({ from: pool, min: 1, max: 1, title: 'Special Summon 1 monster' });
      if (ts.length) g.specialSummon(ts[0], { position: ${/defense/.test(d) ? `'defense'` : `'attack'`} });
    },
  });`, `Special Summon 1 matching monster from your ${from === 'grave' ? 'GY' : from}.`, true);
    }

    // ---------- fusion summon spells ----------
    if (out.length === 0 && /fusion summon 1 fusion monster from your extra deck/.test(d) && (isSpell || isTrap)) {
      const eitherField = /using monsters from (?:either field|both fields)/.test(d);
      const discardCost = /discard 1 card;/.test(d);
      T(out, 'activate', `c.activate({
    description: 'Fusion Summon 1 Fusion Monster from your Extra Deck, using monsters from your hand or field${eitherField ? ' or the opponent field' : ''} as material (approximation: pick any 2).',
    ${discardCost ? `cost: async (g) => {
      const hs = await g.selectCards({ from: g.hand(g.player), min: 1, max: 1, title: 'Discard 1 card' });
      if (!hs.length) return false;
      g.discard(hs[0], { reason: 'cost' });
    },` : ''}
    condition: (g) => g.extraDeck(g.player).some((h) => h.isFusion()) && g.freeMonsterZones(g.player) > 0,
    operation: async (g) => {
      const mats = [...g.hand(g.player).filter((h) => h.isMonster()), ...g.monsters(g.player).filter((h) => !h.raw.faceDown)${eitherField ? `, ...g.monsters(${OPPO}).filter((h) => !h.raw.faceDown)` : ''}];
      if (mats.length < 2) return;
      const picked = await g.selectCards({ from: mats, min: 2, max: 2, title: 'Choose 2 Fusion Materials' });
      if (picked.length < 2) return;
      const fusions = g.extraDeck(g.player).filter((h) => h.isFusion());
      const f = await g.selectCards({ from: fusions, min: 1, max: 1, title: 'Choose 1 Fusion Monster to Summon' });
      if (!f.length) return;
      for (const p of picked) g.sendToGrave(p, { reason: 'material' });
      g.specialSummon(f[0]);
    },
  });`, 'Fusion Summon 1 Fusion Monster from your Extra Deck (materials approximated as any 2 monsters).', true);
    }

    // ---------- destroy family ----------
    if (out.length === 0 && /destroy all spell(?: and trap|\/trap) cards? your opponent controls/.test(d)) {
      T(out, 'activate', `c.activate({
    description: 'Destroy all Spells/Traps your opponent controls.',
    operation: (g) => { g.destroy(g.spellTraps(${OPPO})); },
  });`, 'Destroy all Spells/Traps your opponent controls.', false);
    }
    if (out.length === 0 && /destroy all (?:attack position )?monsters your opponent controls/.test(d) && (isSpell || isTrap)) {
      const atkPos = /attack position/.test(d);
      T(out, 'activate', `c.activate({
    description: 'Destroy all ${atkPos ? 'Attack Position ' : ''}monsters your opponent controls.',
    operation: (g) => { g.destroy(g.monsters(${OPPO})${atkPos ? '.filter((h) => h.inAttackPosition())' : ''}); },
  });`, `Destroy all ${atkPos ? 'Attack Position ' : ''}monsters your opponent controls.`, false);
    }
    if (out.length === 0 && /(?:pay \d+ lp, then )?(?:discard 1 card, then )?target (?:1|up to 2) (?:face-up )?spells?\/traps? on the field; (?:banish|destroy)(?: that target| them)?/.test(d)) {
      const banish = /banish/.test(d);
      const pay = n((d.match(/pay (\d+) lp/) || [])[1]);
      const upTo2 = /up to 2/.test(d);
      T(out, 'activate', `c.activate({
    speed: ${speed},
    description: '${pay ? `Pay ${pay} LP, then ` : ''}Target ${upTo2 ? 'up to 2' : '1'} Spell/Trap${upTo2 ? 's' : ''} on the field; ${banish ? 'banish' : 'destroy'} ${upTo2 ? 'them' : 'it'}.',
    ${pay ? `condition: (g) => g.lp(g.player) > ${pay} && g.spellTraps('both').length > 0,` : `condition: (g) => g.spellTraps('both').length > 0,`}
    ${pay ? `cost: (g) => { g.damage(g.player, ${pay}, { reason: 'cost' }); },` : ''}
    operation: async (g) => {
      const pool = g.spellTraps('both');
      if (!pool.length) return;
      const ts = await g.selectCards({ from: pool, min: 1, max: ${upTo2 ? 2 : 1}, title: '${banish ? 'Banish' : 'Destroy'} Spell/Trap${upTo2 ? 's (max 2)' : ''}' });
      if (ts.length) g.${banish ? 'banish' : 'destroy'}(ts);
    },
  });`, `${pay ? `Pay ${pay} LP, then ` : ''}${banish ? 'Banish' : 'Destroy'} ${upTo2 ? 'up to 2' : '1'} Spell/Trap${upTo2 ? 's' : ''} on the field.`, false);
    }
    if (out.length === 0 && /discard 1 card, then target 1 card on the field; destroy it/.test(d)) {
      T(out, 'activate', `c.activate({
    speed: ${speed},
    description: 'Discard 1 card, then target 1 card on the field; destroy it.',
    condition: (g) => g.hand(g.player).length > 0 && g.cards({ player: 'both', location: ['monster', 'spell', 'field'] }).length > 0,
    cost: async (g) => {
      const hs = await g.selectCards({ from: g.hand(g.player), min: 1, max: 1, title: 'Discard 1 card' });
      if (!hs.length) return false;
      g.discard(hs[0], { reason: 'cost' });
    },
    operation: async (g) => {
      const pool = g.cards({ player: 'both', location: ['monster', 'spell', 'field'] });
      if (!pool.length) return;
      const ts = await g.selectCards({ from: pool, min: 1, max: 1, title: 'Destroy 1 card on the field' });
      if (ts.length) g.destroy(ts);
    },
  });`, 'Discard 1 card, then destroy 1 card on the field.', false);
    }
    if (out.length === 0 && /target 1 card on the field; (?:destroy|banish)/.test(d)) {
      const banish = /banish/.test(d);
      T(out, 'activate', `c.activate({
    speed: ${speed},
    description: 'Target 1 card on the field; ${banish ? 'banish' : 'destroy'} it.',
    condition: (g) => g.cards({ player: 'both', location: ['monster', 'spell', 'field'] }).filter((h) => h.uid !== g.card?.uid).length > 0,
    operation: async (g) => {
      const pool = g.cards({ player: 'both', location: ['monster', 'spell', 'field'] }).filter((h) => h.uid !== g.card?.uid);
      if (!pool.length) return;
      const ts = await g.selectCards({ from: pool, min: 1, max: 1, title: '${banish ? 'Banish' : 'Destroy'} 1 card on the field' });
      if (ts.length) g.${banish ? 'banish' : 'destroy'}(ts);
    },
  });`, `${banish ? 'Banish' : 'Destroy'} 1 card on the field.`, false);
    }
    if (out.length === 0 && /target 1 face-down monster on the field; destroy/.test(d)) {
      T(out, 'activate', `c.activate({
    speed: ${speed},
    description: 'Target 1 face-down monster on the field; destroy it (and banish it, plus copies in both Decks).',
    condition: (g) => g.monsters('both').some((h) => h.raw.faceDown),
    operation: async (g) => {
      const pool = g.monsters('both').filter((h) => h.raw.faceDown);
      if (!pool.length) return;
      const ts = await g.selectCards({ from: pool, min: 1, max: 1, title: 'Destroy 1 face-down monster' });
      if (!ts.length) return;
      g.destroy(ts[0]);
      g.banish(ts[0]);
      for (const p of [g.player, ${OPPO}]) { const same = g.deck(p).filter((h) => h.id === ts[0].id); if (same.length) g.banish(same); }
    },
  });`, 'Destroy 1 face-down monster and banish it (plus Deck copies).', true);
    }
    if (out.length === 0 && /activate 1 of these effects/.test(d) && /destroy all/.test(d) && /(?:if you control no face-up cards)/.test(d)) {
      T(out, 'activate', `c.activate({
    description: 'If you control no face-up cards: destroy all Attack Position monsters your opponent controls OR all Spells/Traps they control.',
    condition: (g) => g.cards({ player: g.player, location: ['monster', 'spell', 'field'], faceUp: true }).length === 0 && (g.monsters(${OPPO}).filter((h) => h.inAttackPosition()).length > 0 || g.spellTraps(${OPPO}).length > 0),
    operation: async (g) => {
      const opt = await g.selectOption(g.player, ['Destroy all Attack Position monsters your opponent controls', 'Destroy all Spells/Traps your opponent controls']);
      if (opt === 1) g.destroy(g.monsters(${OPPO}).filter((h) => h.inAttackPosition()));
      else g.destroy(g.spellTraps(${OPPO}));
    },
  });`, 'If you control no face-up cards: destroy all opponent Attack Position monsters or all their Spells/Traps.', true);
    }
    if (out.length === 0 && /target (?:up to )?(\d+) cards? on the field; destroy/.test(d) && isTrap) {
      const k = /up to 2/.test(d) ? 2 : 1;
      const costTrib = /tribute 1 winged beast/.test(d) ? { race: 'winged beast' } : /tribute 1 plant/.test(d) ? { race: 'plant' } : null;
      T(out, 'activate', `c.activate({
    speed: 2,
    description: '${costTrib ? 'Tribute 1 ' + costTrib.race + ' monster, then ' : ''}target ${k === 2 ? 'up to 2' : '1'} card${k === 2 ? 's' : ''} on the field; destroy ${k === 2 ? 'them' : 'it'}.',
    ${costTrib ? `condition: (g) => g.monsters(g.player).some((h) => String(h.race || '').toLowerCase() === ${esc(costTrib.race)}) && g.cards({ player: 'both', location: ['monster', 'spell', 'field'] }).length > 0,` : `condition: (g) => g.cards({ player: 'both', location: ['monster', 'spell', 'field'] }).filter((h) => h.uid !== g.card?.uid).length > 0,`}
    operation: async (g) => {
      ${costTrib ? `const trib = g.monsters(g.player).filter((h) => String(h.race || '').toLowerCase() === ${esc(costTrib.race)});
      if (!trib.length) return;
      const tt = await g.selectCards({ from: trib, min: 1, max: 1, title: 'Tribute 1 ${costTrib.race} monster' });
      if (!tt.length) return;
      g.sendToGrave(tt[0], { reason: 'tribute' });` : ''}
      const pool = g.cards({ player: 'both', location: ['monster', 'spell', 'field'] }).filter((h) => h.uid !== g.card?.uid);
      if (!pool.length) return;
      const ts = await g.selectCards({ from: pool, min: 1, max: ${k}, title: 'Destroy ${k === 2 ? 'up to 2' : '1'} card${k === 2 ? 's' : ''} on the field' });
      if (ts.length) g.destroy(ts);
    },
  });`, `${costTrib ? 'Tribute 1 ' + costTrib.race + ', then ' : ''}destroy ${k === 2 ? 'up to 2' : '1'} card${k === 2 ? 's' : ''} on the field.`, true);
    }

    // ---------- banish from deck (Gold Sarcophagus) ----------
    if (out.length === 0 && /banish 1 card from your deck, face-up/.test(d)) {
      T(out, 'activate', `c.activate({
    description: 'Banish 1 card from your Deck, face-up. During your second Standby Phase after activation: add it to your hand.',
    condition: (g) => g.deckCount(g.player) > 0,
    operation: async (g) => {
      const pool = g.deck(g.player);
      const ts = await g.selectCards({ from: pool, min: 1, max: 1, title: 'Banish 1 card from your Deck (face-up)' });
      if (!ts.length) return;
      g.banish(ts[0]);
      g.setFlag(g.card, 'sarcUid', ts[0].raw.instanceId);
      g.setFlag(g.card, 'sarcTurn', g.turn);
      g.shuffle(g.player);
    },
  });`, 'Banish 1 card from your Deck face-up; add it to your hand during your 2nd Standby Phase.', false);
      T(out, 'trigger', `c.trigger({
    event: 'phase_start', range: ['field'],
    description: 'During your 2nd Standby Phase: add the banished card to your hand.',
    condition: (g) => g.event.phase === 'standby' && g.event.player === g.player && g.flag(g.card, 'sarcUid') && g.turn >= (g.flag(g.card, 'sarcTurn') || 0) + 2,
    operation: (g) => {
      const c2 = g.find(g.flag(g.card, 'sarcUid'));
      if (c2) { g.toHand(c2); g.destroy(g.card); }
    },
  });`, '2nd Standby Phase: add the banished card to your hand.', false);
    }

    // ---------- counters / negate activation ----------
    if (out.length === 0 && /negate/.test(d) && /(activation|effect|summon)/.test(d) && (isSpell || isTrap)) {
      const pay = n((d.match(/pay (?:half your lp|(\d+) lp|(\d+) life points)/) || [])[1] || (d.match(/pay (\d+) life points/) || [])[1] || 0);
      const halfLP = /pay half your lp/.test(d);
      const discard = /discard 1 (?:card|spell)/.test(d);
      const destroyIt = /and if you do, destroy/.test(d);
      const what = /monster effect/.test(d) ? 'monster' : /trap/.test(d) ? 'trap' : /spell/.test(d) ? 'spell' : null;
      const summonN = /negate (?:the )?(?:special summon|summon)/.test(d);
      const condBits = ['!!g.chainLink', 'g.chainLink.player !== g.player'];
      if (what === 'monster') condBits.push('g.chainLink.card.isMonster()');
      if (what === 'trap') condBits.push('g.chainLink.card.isTrap()');
      if (what === 'spell') condBits.push('g.chainLink.card.isSpell()');
      const kind = isTrap ? (summonN ? 'trigger' : 'activate') : 'activate';
      const opBody = summonN
        ? `if (g.eventCard) g.destroy(g.eventCard);`
        : `g.negate(g.chainLink, { destroy: ${destroyIt} });${/shuffle that card into the deck/.test(d) ? ' if (g.chainLink.card) g.toDeck(g.chainLink.card, { position: "shuffle" });' : ''}${/your opponent draws 1 card/.test(d) ? ` g.draw(${OPPO}, 1);` : ''}`;
      if (summonN && isTrap) {
        T(out, 'trigger', `c.trigger({
    event: 'summoned', speed: 3,
    description: ${esc(card.desc.split('\n')[0])},
    condition: (g) => g.eventCard && g.eventCard.controller !== g.player${/exactly 1 monster/.test(d) ? '' : ''},
    ${pay && !halfLP ? `cost: (g) => { g.damage(g.player, ${pay}, { reason: 'cost' }); },` : halfLP ? `cost: (g) => { const p = Math.floor(g.lp(g.player) / 2); if (p < 1) return false; g.damage(g.player, p, { reason: 'cost' }); },` : ''}
    operation: (g) => { ${opBody} },
  });`, card.desc.split('\n')[0] + ' (approximation: destroys the Summoned monster).', true);
      } else {
        T(out, 'activate', `c.activate({
    speed: 3,
    description: ${esc(card.desc.split('\n')[0])},
    condition: (g) => ${condBits.join(' && ')},
    ${discard ? `cost: async (g) => {
      const pool = g.hand(g.player)${/discard 1 spell/.test(d) ? '.filter((h) => h.isSpell())' : ''};
      if (!pool.length) return false;
      const ts = await g.selectCards({ from: pool, min: 1, max: 1, title: 'Discard 1 card' });
      if (!ts.length) return false;
      g.discard(ts[0], { reason: 'cost' });
    },` : pay && !halfLP ? `cost: (g) => { g.damage(g.player, ${pay}, { reason: 'cost' }); },` : halfLP ? `cost: (g) => { const p = Math.floor(g.lp(g.player) / 2); if (p < 1) return false; g.damage(g.player, p, { reason: 'cost' }); },` : ''}
    operation: (g) => { ${opBody} },
  });`, card.desc.split('\n')[0], true);
      }
    }

    // ---------- negate special summon traps (Black Horn of Heaven etc.) ----------
    if (out.length === 0 && isTrap && /negate the (?:special summon|summon)/.test(d)) {
      const costTrib = /tribute 1 monster/.test(d);
      const sendSynchro = /sending 1 face-up synchro monster you control to the grave/.test(d);
      T(out, 'trigger', `c.trigger({
    event: 'special_summoned', speed: 2,
    description: "When your opponent Special Summons a monster: negate the Summon and destroy it${costTrib ? ' (Tribute 1 monster as cost)' : sendSynchro ? ' (send 1 face-up Synchro to the GY as cost)' : ''}.",
    condition: (g) => g.eventCard && g.eventCard.controller !== g.player${sendSynchro ? ' && g.monsters(g.player).some((h) => h.isSynchro() && !h.raw.faceDown)' : ''},
    ${costTrib ? `cost: async (g) => {
      const pool = g.monsters(g.player).filter((h) => !h.raw.faceDown);
      if (!pool.length) return false;
      const ts = await g.selectCards({ from: pool, min: 1, max: 1, title: 'Tribute 1 monster' });
      if (!ts.length) return false;
      g.sendToGrave(ts[0], { reason: 'tribute' });
    },` : sendSynchro ? `cost: async (g) => {
      const pool = g.monsters(g.player).filter((h) => h.isSynchro() && !h.raw.faceDown);
      if (!pool.length) return false;
      const ts = await g.selectCards({ from: pool, min: 1, max: 1, title: 'Send 1 face-up Synchro to the GY' });
      if (!ts.length) return false;
      g.sendToGrave(ts[0], { reason: 'cost' });
    },` : ''}
    operation: (g) => { if (g.eventCard) { g.destroy(g.eventCard); g.log('Special Summon negated (approximation).'); } },
  });`, 'Negate the Special Summon and destroy the monster (approximation).', true);
    }

    // ---------- attack response traps (extended) ----------
    const attackResp = isTrap && /when an? opponent'?s? monster declares an attack|when an? opponent'?s? monster attacks/.test(d);
    const conds = attackResp ? 'condition: (g) => g.eventCard && g.eventCard.controller !== g.player,' : '';
    if (attackResp && out.length === 0 && (/target the attacking monster; destroy/.test(d) || /destroy that target/.test(d))) {
      T(out, 'trigger', `c.trigger({
    event: 'attack_declared', speed: 2,
    description: 'When an opponent monster declares an attack: target the attacking monster; destroy it.',
    ${conds}
    operation: (g) => { if (g.eventCard) g.destroy(g.eventCard); },
  });`, 'When an opponent monster attacks: destroy it.', false);
    } else if (out.length === 0 && isTrap && /that target loses (\d+) atk/.test(d)) {
      const lose = n(d.match(/that target loses (\d+) atk/)[1]);
      T(out, 'trigger', `c.trigger({
    event: 'attack_declared', speed: 2,
    description: 'When an opponent monster declares an attack: target it; it loses ${lose} ATK until the end of this turn.',
    condition: (g) => g.eventCard && g.eventCard.controller !== g.player,
    operation: (g) => { if (g.eventCard) g.modifyStat(g.eventCard, { atk: -${lose} }, { duration: 'end_turn' }); },
  });`, `When an opponent monster attacks: it loses ${lose} ATK.`, false);
    }

    // ---------- position change spells/traps ----------
    if (out.length === 0 && /target 1 (?:face-up )?monster on the field; change (?:that target|it) to face-down defense/.test(d)) {
      T(out, 'activate', `c.activate({
    speed: ${isSpell && /quick/.test(d) ? 2 : isTrap ? 2 : 1},
    description: 'Target 1 face-up monster on the field; change it to face-down Defense Position.',
    condition: (g) => g.monsters('both').some((h) => !h.raw.faceDown),
    operation: async (g) => {
      const pool = g.monsters('both').filter((h) => !h.raw.faceDown);
      if (!pool.length) return;
      const ts = await g.selectCards({ from: pool, min: 1, max: 1, title: 'Change 1 monster to face-down Defense' });
      if (ts.length) g.changePosition(ts[0], 'facedown');
    },
  });`, 'Target 1 face-up monster; change it to face-down Defense Position.', false);
    }
    if (out.length === 0 && /change (?:all|as many) face-up monsters on the field to face-down defense/.test(d)) {
      const endFlip = /during the end phase of this turn, change as many face-down defense position monsters/.test(d);
      T(out, 'activate', `c.activate({
    description: 'Change all face-up monsters on the field to face-down Defense Position.${endFlip ? ' During the End Phase, flip them face-up again.' : ''}',
    condition: (g) => g.monsters('both').some((h) => !h.raw.faceDown),
    operation: (g) => { for (const m of g.monsters('both').filter((h) => !h.raw.faceDown)) { g.changePosition(m, 'facedown'); } ${endFlip ? 'g.setFlag(g.card, "eclipse", g.turn);' : ''} },
  });`, 'Change all face-up monsters to face-down Defense Position.', false);
      if (endFlip) {
        T(out, 'trigger', `c.trigger({
    event: 'turn_end', range: ['field'], mandatory: true,
    description: 'End Phase: flip the face-down monsters face-up again.',
    condition: (g) => g.flag(g.card, 'eclipse') === g.turn,
    operation: (g) => { for (const m of g.monsters('both').filter((h) => h.raw.faceDown)) g.flipFaceUp(m); },
  });`, 'End Phase: flip the monsters face-up again.', true);
      }
    }
    if (out.length === 0 && /change all monsters your opponent controls to face-down defense/.test(d) && isSpell && /swords of concealing/.test(card.name.toLowerCase())) {
      T(out, 'activate', `c.activate({
    stays: true,
    description: 'Change all monsters your opponent controls to face-down Defense Position. Destroy this card during your 2nd Standby Phase after activation.',
    operation: (g) => {
      for (const m of g.monsters(${OPPO}).filter((h) => !h.raw.faceDown)) g.changePosition(m, 'facedown');
      g.setFlag(g.card, 'concealTurn', g.turn);
    },
  });`, 'Change all opponent monsters to face-down Defense Position.', false);
      T(out, 'trigger', `c.trigger({
    event: 'phase_start', range: ['field'], mandatory: true,
    description: '2nd Standby Phase: destroy this card.',
    condition: (g) => g.event.phase === 'standby' && g.event.player === g.player && g.flag(g.card, 'concealTurn') && g.turn >= g.flag(g.card, 'concealTurn') + 2,
    operation: (g) => { g.destroy(g.card); },
  });`, '2nd Standby Phase: destroy this card.', true);
    }

    // ---------- control-steal spells (approximation) ----------
    if (out.length === 0 && /take control of (?:that target|1 monster your opponent controls)/.test(d) && (isSpell || isTrap)) {
      const pay = n((d.match(/pay (\d+) lp/) || [])[1]);
      const endPhase = /until the end phase/.test(d);
      T(out, 'activate', `c.activate({
    description: '${pay ? `Pay ${pay} LP, then ` : ''}Target 1 face-up monster your opponent controls; take control of it until the End Phase (approximated: it cannot attack or change position while controlled).',
    ${pay ? `condition: (g) => g.lp(g.player) > ${pay} && g.monsters(${OPPO}).filter((h) => !h.raw.faceDown).length > 0,
    cost: (g) => { g.damage(g.player, ${pay}, { reason: 'cost' }); },` : `condition: (g) => g.monsters(${OPPO}).filter((h) => !h.raw.faceDown).length > 0,`}
    operation: async (g) => {
      const pool = g.monsters(${OPPO}).filter((h) => !h.raw.faceDown);
      if (!pool.length) return;
      const ts = await g.selectCards({ from: pool, min: 1, max: 1, title: 'Take control of 1 monster' });
      if (!ts.length) return;
      g.addProp(ts[0], 'cannot_attack', { duration: ${endPhase ? '"end_turn"' : '"end_turn"'} });
      g.addProp(ts[0], 'cannot_change_position', { duration: ${endPhase ? '"end_turn"' : '"end_turn"'} });
      g.log('Control change approximated: the monster cannot attack or change position this turn.');
    },
  });`, `${pay ? `Pay ${pay} LP, then ` : ''}Take control of 1 opponent monster until the End Phase (approximated).`, true);
    }

    // ---------- generic attack response (loses ATK) ----------
    if (out.length === 0 && attackResp) {
      const lose = n((d.match(/(?:it |that target )?loses (\d+) atk/) || [])[1]);
      if (lose > 0) {
        T(out, 'trigger', `c.trigger({
    event: 'attack_declared', speed: 2,
    description: 'When an opponent monster declares an attack: it loses ${lose} ATK until the end of this turn.',
    ${conds}
    operation: (g) => { if (g.eventCard) g.modifyStat(g.eventCard, { atk: -${lose} }, { duration: 'end_turn' }); },
  });`, `When an opponent monster attacks: it loses ${lose} ATK.`, false);
      }
    }
    if (out.length === 0 && /(?:you take|your opponent takes) no (?:battle )?damage/.test(d) && (isTrap || isSpell)) {
      T(out, 'activate', `c.activate({
    speed: ${isTrap ? 2 : 1},
    description: ${esc(card.desc.split('\n')[0])},
    operation: (g) => { g.noBattleDamage(g.player); },
  });`, 'You take no battle damage this turn.', true);
    }

    // ---------- skill negation (effect negation of monsters) ----------
    if (out.length === 0 && /(?:negate the effects|negate its effects|has its effects negated|its effects are negated|effects are negated)/.test(d) && (isSpell || isTrap)) {
      const allOpp = /all face-up monsters|face-up monsters your opponent currently controls/.test(d);
      const untilTurn = /until the end of this turn/.test(d);
      T(out, 'activate', `c.activate({
    speed: ${isTrap ? 2 : 1},
    description: ${esc(card.desc.split('\n')[0] + (untilTurn ? '' : ' (approximation: negated while this card remains on the field)'))},
    ${allOpp ? `condition: (g) => g.monsters(${OPPO}).filter((h) => !h.raw.faceDown).length > 0,` : `condition: (g) => g.monsters('both').filter((h) => !h.raw.faceDown && h.isEffect()).length > 0,`}
    operation: async (g) => {
      const pool = ${allOpp ? `g.monsters(${OPPO}).filter((h) => !h.raw.faceDown)` : `g.monsters('both').filter((h) => !h.raw.faceDown && h.isEffect())`};
      if (!pool.length) return;
      const ts = await g.selectCards({ from: pool, min: 1, max: ${allOpp ? 'pool.length' : '1'}, title: 'Negate 1 monster\\'s effects' });
      if (!ts.length) return;
      for (const t of ts) g.addProp(t, 'negated_effects', { duration: ${untilTurn ? '"end_turn"' : '"permanent"'} });
    },
  });`, card.desc.split('\n')[0] + ' (effect negation approximation).', true);
    }
    if (out.length === 0 && /negate the effects of all face-up monsters while they are face-up/.test(d) && /pay 1000 lp/.test(d)) {
      T(out, 'activate', `c.activate({
    stays: true,
    description: 'Pay 1000 LP: negate the effects of all face-up monsters while they are face-up on the field.',
    condition: (g) => g.lp(g.player) > 1000,
    cost: (g) => { g.damage(g.player, 1000, { reason: 'cost' }); },
    operation: (g) => { g.log('All face-up monster effects are negated while this card is on the field.'); },
  });`, 'Pay 1000 LP: negate all face-up monster effects (while this card remains).', true);
      T(out, 'continuous', `c.continuous({
    range: ['spell'], props: ['negated_effects'],
    appliesTo: (g, t) => g.monsters('both').some((h) => h.uid === t.uid),
    description: 'All face-up monsters have their effects negated.',
  });`, 'All face-up monsters have their effects negated.', true);
    }

    // ---------- LP / damage spells ----------
    if (out.length === 0 && /inflict (\d+) damage to your opponent'?s? ?(?:life points)?/.test(d) && (isSpell || isTrap)) {
      const amt = n(d.match(/inflict (\d+) damage/)[1]);
      const pay = n((d.match(/pay (\d+) (?:lp|life points)/) || [])[1]);
      T(out, 'activate', `c.activate({
    description: '${pay ? `Pay ${pay} LP, then ` : ''}Inflict ${amt} damage to your opponent.',
    ${pay ? `condition: (g) => g.lp(g.player) > ${pay}, cost: (g) => { g.damage(g.player, ${pay}, { reason: 'cost' }); },` : ''}
    operation: (g) => { g.damage(${OPPO}, ${amt}); },
  });`, `${pay ? `Pay ${pay} LP, then ` : ''}Inflict ${amt} damage.`, false);
    }
    if (out.length === 0 && /(?:you |both players )?gain (\d+) (?:life points|lp)/.test(d) && (isSpell || isTrap)) {
      const amt = n(d.match(/gain (\d+) (?:life points|lp)/)[1]);
      T(out, 'activate', `c.activate({
    description: 'Gain ${amt} LP.',
    operation: (g) => { g.heal(g.player, ${amt}); },
  });`, `Gain ${amt} LP.`, false);
    }

    // ---------- halve ATK spells ----------
    if (out.length === 0 && /halve the atk of 1 monster, and if you do, add that lost atk to the other/.test(d)) {
      T(out, 'activate', `c.activate({
    description: 'Target 2 face-up monsters: halve the ATK of 1 and add that lost ATK to the other (until end of turn).',
    condition: (g) => g.monsters('both').filter((h) => !h.raw.faceDown).length >= 2,
    operation: async (g) => {
      const pool = g.monsters('both').filter((h) => !h.raw.faceDown);
      const a = await g.selectCards({ from: pool, min: 1, max: 1, title: 'Halve 1 monster\\'s ATK' });
      if (!a.length) return;
      const b = await g.selectCards({ from: pool.filter((h) => h.uid !== a[0].uid), min: 1, max: 1, title: 'Add the lost ATK to 1 monster' });
      if (!b.length) return;
      const half = Math.floor(a[0].atk / 2);
      g.modifyStat(a[0], { atk: -half }, { duration: 'end_turn' });
      g.modifyStat(b[0], { atk: half }, { duration: 'end_turn' });
    },
  });`, 'Halve 1 monster\'s ATK and give the lost ATK to another (end of turn).', true);
    }
    if (out.length === 0 && /(?:target 1 face-up monster on the field; )?(?:its |that target'?s? )original atk becomes halved/.test(d)) {
      T(out, 'activate', `c.activate({
    speed: ${isTrap ? 2 : 1},
    description: 'Target 1 face-up monster on the field; its original ATK becomes halved until the end of this turn.',
    condition: (g) => g.monsters('both').some((h) => !h.raw.faceDown),
    operation: async (g) => {
      const pool = g.monsters('both').filter((h) => !h.raw.faceDown);
      if (!pool.length) return;
      const ts = await g.selectCards({ from: pool, min: 1, max: 1, title: 'Halve 1 monster\\'s ATK' });
      if (ts.length) g.modifyStat(ts[0], { setAtk: Math.floor(ts[0].baseAtk / 2) }, { duration: 'end_turn' });
    },
  });`, 'Halve 1 monster\'s original ATK (end of turn).', false);
    }
    if (out.length === 0 && /target 1 (?:face-up )?monster on the field;[^;]*?(gains|loses) (\d+) atk/.test(d)) {
      const amt = n(d.match(/(?:gains|loses) (\d+) atk/)[1]);
      const gain = /gains/.test(d);
      T(out, 'activate', `c.activate({
    speed: ${isTrap ? 2 : 1},
    description: 'Target 1 face-up monster on the field; it ${gain ? 'gains' : 'loses'} ${amt} ATK until the end of this turn.',
    condition: (g) => g.monsters('both').some((h) => !h.raw.faceDown),
    operation: async (g) => {
      const pool = g.monsters('both').filter((h) => !h.raw.faceDown);
      if (!pool.length) return;
      const ts = await g.selectCards({ from: pool, min: 1, max: 1, title: '${gain ? 'Boost' : 'Weaken'} 1 monster' });
      if (ts.length) g.modifyStat(ts[0], { atk: ${gain ? amt : -amt} }, { duration: 'end_turn' });
    },
  });`, `Target 1 face-up monster: ${gain ? 'gains' : 'loses'} ${amt} ATK (end of turn).`, false);
    }

    // ---------- double ATK (Limiter Removal) ----------
    if (out.length === 0 && /double the atk of all machine monsters you currently control/.test(d)) {
      T(out, 'activate', `c.activate({
    description: 'Double the ATK of all Machine monsters you control, until the end of this turn. Destroy them during the End Phase.',
    condition: (g) => g.monsters(g.player).filter((h) => String(h.race || '').toLowerCase() === 'machine').length > 0,
    operation: (g) => {
      const ms = g.monsters(g.player).filter((h) => String(h.race || '').toLowerCase() === 'machine');
      for (const m of ms) g.modifyStat(m, { atk: m.atk }, { duration: 'end_turn' });
      g.setFlag(g.card, 'limiter', g.turn);
    },
  });`, 'Double the ATK of all Machines you control (end of turn).', true);
      T(out, 'trigger', `c.trigger({
    event: 'turn_end', range: ['field'], mandatory: true,
    description: 'End Phase: destroy those Machine monsters.',
    condition: (g) => g.flag(g.card, 'limiter') === g.turn,
    operation: (g) => { g.destroy(g.monsters(g.player).filter((h) => String(h.race || '').toLowerCase() === 'machine')); },
  });`, 'End Phase: destroy those Machines.', true);
    }

    // ---------- dimensional fissure (banish instead of grave) ----------
    if (out.length === 0 && /any monster sent to the gy is banished instead/.test(d)) {
      T(out, 'trigger', `c.trigger({
    event: 'sent_to_grave', range: ['field'], mandatory: true,
    description: 'Any monster sent to the GY is banished instead.',
    condition: (g) => g.event.card && g.event.card.isMonster() && g.event.card.location === 'grave' && ['monster', 'spell', 'field'].includes(String(g.event.from || '')),
    operation: (g) => { g.banish(g.event.card); },
  });`, 'Monsters sent to the GY are banished instead.', true);
    }

    // ---------- attack negation / battle traps misc ----------
    if (out.length === 0 && isTrap && /target the attacking monster; (?:destroy|that target loses)/.test(d) || (out.length === 0 && isTrap && /that target loses (\d+) atk until the end of this turn/.test(d))) {
      const lose = n((d.match(/loses (\d+) atk/) || [])[1]);
      T(out, 'trigger', `c.trigger({
    event: 'attack_declared', speed: 2,
    description: 'When an opponent monster declares an attack: target it; it ${lose ? `loses ${lose} ATK` : 'is destroyed'}.',
    condition: ${conds}
    operation: (g) => { if (g.eventCard) { ${lose ? `g.modifyStat(g.eventCard, { atk: -${lose} }, { duration: 'end_turn' });` : 'g.destroy(g.eventCard);'} } },
  });`, `When an opponent monster attacks: ${lose ? `it loses ${lose} ATK` : 'destroy it'}.`, false);
    }

// ---- continuous spells: attack restriction / per-level loss (not field spells) ----
    if (out.length === 0 && /monsters with (\d+) or more atk cannot declare an attack/.test(d)) {
      const atkMin = n(d.match(/monsters with (\d+) or more atk cannot declare an attack/)[1]);
      T(out, 'continuous', `c.continuous({ range: ['spell'], props: ['cannot_attack'], appliesTo: (g, t) => t.atk >= ${atkMin}, description: 'Monsters with ${atkMin} or more ATK cannot declare an attack.' });`,
        `Monsters with ${atkMin}+ ATK cannot attack.`, true);
      T(out, 'trigger', `c.trigger({
    event: 'phase_start', range: ['spell'], mandatory: true,
    description: 'Once per turn, during your Standby Phase: pay 100 LP or destroy this card.',
    condition: (g) => g.event.phase === 'standby' && g.event.player === g.player,
    operation: (g) => { if (g.lp(g.player) >= 100) g.damage(g.player, 100, { reason: 'cost' }); else g.destroy(g.card); },
  });`, 'Standby Phase: pay 100 LP or destroy this card.', true);
    }
    if (out.length === 0 && /level (\d+) or higher monsters cannot attack/.test(d)) {
      const lvMin = n(d.match(/level (\d+) or higher monsters cannot attack/)[1]);
      T(out, 'continuous', `c.continuous({ range: ['spell'], props: ['cannot_attack'], appliesTo: (g, t) => Number(t.level || 0) >= ${lvMin}, description: 'Level ${lvMin} or higher monsters cannot attack.' });`,
        `Level ${lvMin}+ monsters cannot attack.`, true);
    }
    if (out.length === 0 && /(?:each face-up monster your opponent controls |monster )?loses (\d+) atk x its own level/.test(d)) {
      const per = n(d.match(/loses (\d+) atk x its own level/)[1]);
      T(out, 'continuous', `c.continuous({ range: ['spell'], stat: { atk: (g, t) => -${per} * Number(t.level || 0) }, appliesTo: (g, t) => g.monsters(${OPPO}).some((h) => h.uid === t.uid) && !t.raw.faceDown, description: 'Each face-up opponent monster loses ${per} ATK x its own Level.' });`,
        `Opponent monsters lose ${per} ATK x their Level.`, true);
    }

    // ---- target 1 monster on field: destroy / bounce ----
    if (out.length === 0 && /target 1 (?:face-up )?monster on the field; destroy (?:that target|it)/.test(d)) {
      T(out, 'activate', `c.activate({
    speed: ${speed},
    description: 'Target 1 face-up monster on the field; destroy it${/skip your next draw phase/.test(d) ? ' (skip Draw Phase not simulated)' : ''}.',
    condition: (g) => g.monsters('both').some((h) => !h.raw.faceDown),
    operation: async (g) => {
      const pool = g.monsters('both').filter((h) => !h.raw.faceDown);
      if (!pool.length) return;
      const ts = await g.selectCards({ from: pool, min: 1, max: 1, title: 'Destroy 1 monster' });
      if (ts.length) g.destroy(ts);
    },
  });`, 'Target 1 face-up monster on the field; destroy it.', false);
    }
    if (out.length === 0 && /target 1 monster on the field; return that target to the hand/.test(d)) {
      T(out, 'activate', `c.activate({
    speed: ${speed},
    description: 'Target 1 monster on the field; return it to the hand.',
    condition: (g) => g.monsters('both').length > 0,
    operation: async (g) => {
      const pool = g.monsters('both');
      if (!pool.length) return;
      const ts = await g.selectCards({ from: pool, min: 1, max: 1, title: 'Return 1 monster to the hand' });
      if (ts.length) g.toHand(ts);
    },
  });`, 'Target 1 monster on the field; return it to the hand.', false);
    }
    if (out.length === 0 && /target 1 (warrior-type|zombie|fiend|machine|dragon|spellcaster|beast|winged beast|fish|sea serpent|pyro|thunder|plant|reptile|aqua|dinosaur) monster in your (?:graveyard|gy); add that target to your hand/.test(d)) {
      const race = d.match(/target 1 ([\w -]+?) monster in your (?:graveyard|gy)/)[1].replace(/-type$/, '').trim().toLowerCase();
      T(out, 'activate', `c.activate({
    description: 'Target 1 ${race} monster in your GY; add it to your hand.',
    condition: (g) => g.grave(g.player).some((h) => h.isMonster() && String(h.race || '').toLowerCase() === ${esc(race)}),
    operation: async (g) => {
      const pool = g.grave(g.player).filter((h) => h.isMonster() && String(h.race || '').toLowerCase() === ${esc(race)});
      if (!pool.length) return;
      const ts = await g.selectCards({ from: pool, min: 1, max: 1, title: 'Add 1 monster from your GY to your hand' });
      if (ts.length) g.toHand(ts);
    },
  });`, `Add 1 ${race} monster from your GY to your hand.`, false);
    }

    // ---- attack negation with LP gain / damage (Magic Cylinder / Draining Shield) ----
    if (out.length === 0 && isTrap && /negate (?:that|the) attack/.test(d) && /(?:inflict damage to your opponent|gain lp equal)/.test(d)) {
      const dmg = /inflict damage to your opponent equal to (?:the attacking monster|that monster)?/.test(d);
      T(out, 'trigger', `c.trigger({
    event: 'attack_declared', speed: 2,
    description: 'When an opponent monster declares an attack: negate the attack${dmg ? ', and inflict damage to your opponent equal to its ATK' : ', and gain LP equal to its ATK'}.',
    condition: (g) => g.eventCard && g.eventCard.controller !== g.player,
    operation: (g) => {
      const atk = g.eventCard ? Number(g.eventCard.atk || 0) : 0;
      g.negateAttack();
      if (${dmg}) g.damage(${OPPO}, atk); else g.heal(g.player, atk);
    },
  });`, `Negate the attack${dmg ? '; inflict damage equal to the ATK' : '; gain LP equal to the ATK'}.`, false);
    }

    // ---- Ring of Destruction ----
    if (out.length === 0 && /destroy that monster and inflict damage to (?:both players|your opponent)/.test(d) || (out.length === 0 && /ring of destruction/.test(card.name.toLowerCase()) && /inflict damage/.test(d))) {
      T(out, 'activate', `c.activate({
    speed: 2,
    description: 'Target 1 face-up opponent monster: destroy it and inflict damage equal to its ATK to both players (approximation).',
    condition: (g) => g.monsters(${OPPO}).filter((h) => !h.raw.faceDown).length > 0,
    operation: async (g) => {
      const pool = g.monsters(${OPPO}).filter((h) => !h.raw.faceDown);
      if (!pool.length) return;
      const ts = await g.selectCards({ from: pool, min: 1, max: 1, title: 'Target 1 monster' });
      if (!ts.length) return;
      const atk = Number(ts[0].baseAtk || 0);
      g.destroy(ts[0]);
      g.damage(${OPPO}, atk);
      g.damage(g.player, atk);
    },
  });`, 'Destroy 1 opponent monster; both players take damage equal to its ATK.', true);
    }

    // ---- control approximations for spells ----
    if (out.length === 0 && /take control of (?:it|that target|1 monster)/.test(d) && (isSpell || isTrap)) {
      T(out, 'activate', `c.activate({
    speed: ${speed},
    description: 'Target 1 monster your opponent controls; take control until the End Phase (approximated: cannot attack or change position).',
    condition: (g) => g.monsters(${OPPO}).length > 0,
    operation: async (g) => {
      const pool = g.monsters(${OPPO});
      if (!pool.length) return;
      const ts = await g.selectCards({ from: pool, min: 1, max: 1, title: 'Take control of 1 monster' });
      if (ts.length) {
        g.addProp(ts[0], 'cannot_attack', { duration: 'end_turn' });
        g.addProp(ts[0], 'cannot_change_position', { duration: 'end_turn' });
        g.log('Control change approximated.');
      }
    },
  });`, 'Take control of 1 opponent monster until the End Phase (approximated).', true);
    }

    // ---- Royal Decree ----
    if (out.length === 0 && /negate all other trap effects on the field/.test(d)) {
      T(out, 'continuous', `c.continuous({ range: ['spell'], props: ['negate_traps'], description: 'Negate all other Trap effects on the field.' });`,
        'Negate all other Trap effects on the field.', false);
    }

    // ---- Evenly Matched ----
    if (out.length === 0 && /you can make your opponent banish cards from their field face-down/.test(d)) {
      T(out, 'trigger', `c.trigger({
    event: 'battle_end', speed: 2,
    description: 'At the end of the Battle Phase: your opponent banishes cards face-down until they control the same number as you.',
    condition: (g) => g.cards({ player: ${OPPO}, location: ['monster', 'spell', 'field'] }).length > g.cards({ player: g.player, location: ['monster', 'spell', 'field'] }).length,
    operation: (g) => {
      const mine = g.cards({ player: g.player, location: ['monster', 'spell', 'field'] }).length;
      let pool = g.cards({ player: ${OPPO}, location: ['monster', 'spell', 'field'] }).sort((a, b) => b.atk - a.atk);
      while (pool.length > mine) { g.banish(pool[0], { faceDown: true }); pool = pool.slice(1); }
    },
  });`, 'End of Battle Phase: opponent banishes face-down until even with you.', true);
    }

    // ---- viruses ----
    if (out.length === 0 && /tribute 1 dark monster with (\d+) or more atk/.test(d)) {
      const atkMin = n(d.match(/tribute 1 dark monster with (\d+) or more atk/)[1]);
      T(out, 'activate', `c.activate({
    speed: 2,
    description: 'Tribute 1 DARK monster with ${atkMin}+ ATK: your opponent sends all monsters with ${atkMin}+ ATK from their hand to the GY, then sends the top 3 cards of their Deck to the GY.',
    condition: (g) => g.monsters(g.player).some((h) => String(h.attribute || '').toLowerCase() === 'dark' && h.atk >= ${atkMin}),
    cost: async (g) => {
      const pool = g.monsters(g.player).filter((h) => String(h.attribute || '').toLowerCase() === 'dark' && h.atk >= ${atkMin});
      if (!pool.length) return false;
      const ts = await g.selectCards({ from: pool, min: 1, max: 1, title: 'Tribute 1 DARK monster (${atkMin}+ ATK)' });
      if (!ts.length) return false;
      g.sendToGrave(ts[0], { reason: 'tribute' });
    },
    operation: (g) => {
      const hand = g.hand(${OPPO}).filter((h) => h.isMonster() && Number(h.baseAtk || 0) >= ${atkMin});
      if (hand.length) g.discard(hand);
      g.mill(${OPPO}, 3);
    },
  });`, `Virus: opponent's ${atkMin}+ ATK monsters in hand are destroyed, mill 3.`, true);
    }
    if (out.length === 0 && /tribute 1 dark monster with (\d+) or less atk/.test(d)) {
      const atkMax = n(d.match(/tribute 1 dark monster with (\d+) or less atk/)[1]);
      T(out, 'activate', `c.activate({
    speed: 2,
    description: 'Tribute 1 DARK monster with ${atkMax}- ATK: your opponent sends all monsters with ${atkMax}- ATK from their hand to the GY, then mills the top 5 cards of their Deck.',
    condition: (g) => g.monsters(g.player).some((h) => String(h.attribute || '').toLowerCase() === 'dark' && h.atk <= ${atkMax}),
    cost: async (g) => {
      const pool = g.monsters(g.player).filter((h) => String(h.attribute || '').toLowerCase() === 'dark' && h.atk <= ${atkMax});
      if (!pool.length) return false;
      const ts = await g.selectCards({ from: pool, min: 1, max: 1, title: 'Tribute 1 DARK monster (${atkMax}- ATK)' });
      if (!ts.length) return false;
      g.sendToGrave(ts[0], { reason: 'tribute' });
    },
    operation: (g) => {
      const hand = g.hand(${OPPO}).filter((h) => h.isMonster() && Number(h.baseAtk || 0) <= ${atkMax});
      if (hand.length) g.discard(hand);
      g.mill(${OPPO}, 5);
    },
  });`, `Crush Card Virus: opponent's ${atkMax}- ATK monsters destroyed, mill 5.`, true);
    }

    // ---- Daruma Karma Cannon ----
    if (out.length === 0 && /change as many monsters on the field as possible to face-down defense position/.test(d)) {
      T(out, 'activate', `c.activate({
    speed: 2,
    description: 'Change all monsters on the field to face-down Defense Position; then send all face-up monsters to the GY.',
    condition: (g) => g.monsters('both').length > 0,
    operation: (g) => {
      for (const m of g.monsters('both')) g.changePosition(m, 'facedown');
      const left = g.monsters('both').filter((h) => !h.raw.faceDown);
      if (left.length) g.sendToGrave(left);
    },
  });`, 'Change all monsters to face-down Defense; send face-up monsters to the GY.', true);
    }

    // ---- Shadow Spell / Spellbinding Circle ----
    if (out.length === 0 && /it cannot attack or change its battle position/.test(d) && isTrap) {
      const lose = n((d.match(/it loses (\d+) atk/) || [])[1]);
      T(out, 'activate', `c.activate({
    stays: true,
    description: 'Target 1 opponent monster: it loses ${lose || 0} ATK and cannot attack or change its battle position while this card remains on the field.',
    condition: (g) => g.monsters(${OPPO}).length > 0,
    operation: async (g) => {
      const pool = g.monsters(${OPPO});
      if (!pool.length) return;
      const ts = await g.selectCards({ from: pool, min: 1, max: 1, title: 'Target 1 opponent monster' });
      if (!ts.length) return;
      g.setFlag(g.card, 'lockUid', ts[0].raw.instanceId);
      g.addProp(ts[0], 'cannot_attack', { duration: 'permanent' });
      g.addProp(ts[0], 'cannot_change_position', { duration: 'permanent' });
      ${lose ? `g.modifyStat(ts[0], { atk: -${lose} }, { duration: 'permanent' });` : ''}
    },
  });`, `Target 1 opponent monster: cannot attack/position${lose ? `, loses ${lose} ATK` : ''} while this card remains.`, false);
      T(out, 'trigger', `c.trigger({
    event: 'destroyed', range: ['spell'], mandatory: true,
    description: 'When the locked monster is destroyed: destroy this card.',
    condition: (g) => g.eventCard && g.eventCard.raw && g.eventCard.raw.instanceId === g.flag(g.card, 'lockUid'),
    operation: (g) => { g.destroy(g.card); },
  });`, 'When the locked monster is destroyed: destroy this card.', true);
    }

    // ---- Skill Successor ----
    if (out.length === 0 && /target 1 face-up monster you control; it gains (\d+) atk until the end of this turn/.test(d) && isTrap) {
      const amt = n(d.match(/it gains (\d+) atk/)[1]);
      T(out, 'activate', `c.activate({
    speed: 2,
    description: 'Target 1 face-up monster you control: it gains ${amt} ATK until the end of this turn.',
    condition: (g) => g.monsters(g.player).filter((h) => !h.raw.faceDown).length > 0,
    operation: async (g) => {
      const pool = g.monsters(g.player).filter((h) => !h.raw.faceDown);
      if (!pool.length) return;
      const ts = await g.selectCards({ from: pool, min: 1, max: 1, title: 'Boost 1 monster' });
      if (ts.length) g.modifyStat(ts[0], { atk: ${amt} }, { duration: 'end_turn' });
    },
  });`, `Target 1 monster you control: gains ${amt} ATK (end of turn).`, false);
      T(out, 'ignition', `c.ignition({
    range: ['grave'],
    description: 'Banish this card from your GY: 1 monster you control gains ${amt} ATK until the end of this turn.',
    condition: (g) => g.monsters(g.player).filter((h) => !h.raw.faceDown).length > 0,
    limit: { count: 1, per: 'duel' },
    cost: (g) => { g.banish(g.card, { reason: 'cost' }); },
    operation: async (g) => {
      const pool = g.monsters(g.player).filter((h) => !h.raw.faceDown);
      if (!pool.length) return;
      const ts = await g.selectCards({ from: pool, min: 1, max: 1, title: 'Boost 1 monster' });
      if (ts.length) g.modifyStat(ts[0], { atk: ${amt} }, { duration: 'end_turn' });
    },
  });`, `Banish from GY: 1 monster you control gains ${amt} ATK.`, false);
    }

    // ---- Rivalry / There Can Be Only One ----
    if (out.length === 0 && /each player can only control 1 (type of monster|monster of each type)/.test(d)) {
      T(out, 'trigger', `c.trigger({
    event: 'special_summoned', range: ['spell'], mandatory: true,
    description: 'If a player would control 2+ monsters of the same Type: the newest one is sent to the GY.',
    condition: (g) => true,
    operation: (g) => {
      for (const p of [g.player, ${OPPO}]) {
        const ms = g.monsters(p);
        const seen = new Set();
        const extras = [];
        for (const m of ms) { const r = String(m.race || '').toLowerCase(); if (seen.has(r)) extras.push(m); else seen.add(r); }
        if (extras.length) g.sendToGrave(extras);
      }
    },
  });`, 'Duplicate-Types are sent to the GY (summon restriction approximation).', true);
    }
    if (out.length === 0 && /each player can only control 1 type of monster/.test(d)) {
      T(out, 'trigger', `c.trigger({
    event: 'special_summoned', range: ['spell'], mandatory: true,
    description: 'If a player would control 2+ Types of monsters: the newest face-up monster is sent to the GY.',
    condition: (g) => true,
    operation: (g) => {
      for (const p of [g.player, ${OPPO}]) {
        const ms = g.monsters(p).filter((h) => !h.raw.faceDown);
        const types = new Set(ms.map((m) => String(m.race || '').toLowerCase()));
        if (types.size > 1) { const last = ms[ms.length - 1]; if (last) g.sendToGrave(last); }
      }
    },
  });`, 'More than 1 Type: the newest monster is sent to the GY (approximation).', true);
    }

    // ---- Summon Limit ----
    if (out.length === 0 && /neither player can summon more than two times per turn/.test(d)) {
      T(out, 'trigger', `c.trigger({
    event: 'summoned', range: ['spell'], mandatory: true,
    description: 'Neither player can Summon more than 2 times per turn (3rd Summon is destroyed - approximation).',
    condition: (g) => true,
    operation: (g) => {
      const cnt = (g.flag(g.card, 'summonCount') || 0) + 1;
      g.setFlag(g.card, 'summonCount', cnt);
      if (cnt > 2 && g.eventCard) { g.log('Summon Limit exceeded!'); g.destroy(g.eventCard); }
    },
  });`, 'Max 2 Summons per turn (excess destroyed - approximation).', true);
      T(out, 'trigger', `c.trigger({
    event: 'turn_end', range: ['spell'], mandatory: true,
    description: 'Reset the summon counter at the end of the turn.',
    condition: (g) => true,
    operation: (g) => { g.setFlag(g.card, 'summonCount', 0); },
  });`, 'Reset summon counter each turn.', true);
    }

    // ---- Trap Dustshoot ----
    if (out.length === 0 && /look at your opponent's hand, select 1 monster card in it, and return/.test(d)) {
      T(out, 'activate', `c.activate({
    speed: 2,
    description: 'If your opponent has 4+ cards in their hand: look at their hand, return 1 Monster to its owner\\'s hand/deck.',
    condition: (g) => g.hand(${OPPO}).length >= 4 && g.hand(${OPPO}).some((h) => h.isMonster()),
    operation: async (g) => {
      const pool = g.hand(${OPPO}).filter((h) => h.isMonster());
      if (!pool.length) return;
      const ts = await g.selectCards({ from: pool, min: 1, max: 1, title: 'Return 1 Monster to their hand' });
      if (ts.length) g.toHand(ts);
    },
  });`, 'Opponent has 4+ cards: return 1 Monster from their hand.', true);
    }

    // ---- Trap Trick ----
    if (out.length === 0 && /banish 1 normal trap from your deck, except/.test(d)) {
      T(out, 'activate', `c.activate({
    speed: 2,
    description: 'Banish 1 Normal Trap from your Deck, then add a copy of it from your Deck to your hand (Set-from-Deck approximated).',
    condition: (g) => g.deck(g.player).some((h) => h.isTrap()),
    operation: async (g) => {
      const pool = g.deck(g.player).filter((h) => h.isTrap() && h.name.toLowerCase() !== ${esc(String(card.name).toLowerCase())});
      if (!pool.length) return;
      const ts = await g.selectCards({ from: pool, min: 1, max: 1, title: 'Banish 1 Normal Trap from your Deck' });
      if (!ts.length) return;
      g.banish(ts[0]);
      const copy = g.deck(g.player).find((h) => h.id === ts[0].id);
      if (copy) { g.toHand(copy); g.shuffle(g.player); }
    },
  });`, 'Banish 1 Normal Trap from your Deck; add a copy to your hand.', true);
    }

    // ---- Ultimate Offering ----
    if (out.length === 0 && /you can pay 500 life points; immediately after this effect resolves, normal summon\/set 1 monster/.test(d)) {
      T(out, 'ignition', `c.ignition({
    range: ['spell'],
    description: 'Pay 500 LP: Special Summon 1 monster from your hand (Normal Summon approximation).',
    condition: (g) => g.lp(g.player) > 500 && g.hand(g.player).some((h) => h.isMonster()) && g.freeMonsterZones(g.player) > 0,
    limit: { count: 2 },
    cost: (g) => { g.damage(g.player, 500, { reason: 'cost' }); },
    operation: async (g) => {
      const pool = g.hand(g.player).filter((h) => h.isMonster());
      if (!pool.length) return;
      const ts = await g.selectCards({ from: pool, min: 1, max: 1, title: 'Summon 1 monster from your hand' });
      if (ts.length) g.specialSummon(ts[0]);
    },
  });`, 'Pay 500 LP: summon 1 monster from your hand (Normal Summon approximation).', true);
    }

    // ---- Phoenix Wing Wind Blast ----
    if (out.length === 0 && /place that target on the top of the deck/.test(d)) {
      T(out, 'activate', `c.activate({
    speed: 2,
    description: 'Discard 1 card, then target 1 card your opponent controls; place it on top of the Deck.',
    condition: (g) => g.hand(g.player).length > 0 && g.cards({ player: ${OPPO}, location: ['monster', 'spell', 'field'] }).length > 0,
    cost: async (g) => {
      const hs = await g.selectCards({ from: g.hand(g.player), min: 1, max: 1, title: 'Discard 1 card' });
      if (!hs.length) return false;
      g.discard(hs[0], { reason: 'cost' });
    },
    operation: async (g) => {
      const pool = g.cards({ player: ${OPPO}, location: ['monster', 'spell', 'field'] });
      if (!pool.length) return;
      const ts = await g.selectCards({ from: pool, min: 1, max: 1, title: 'Place 1 card on top of the Deck' });
      if (ts.length) g.toDeck(ts, { position: 'top' });
    },
  });`, 'Discard 1 card: place 1 opponent card on top of their Deck.', false);
    }

    // ---- Ego Boost ----
    if (out.length === 0 && /when a monster declares an attack: target 1 face-up monster on the field; it gains (\d+) atk/.test(d)) {
      const amt = n(d.match(/it gains (\d+) atk/)[1]);
      T(out, 'trigger', `c.trigger({
    event: 'attack_declared', speed: 2,
    description: 'When a monster declares an attack: 1 face-up monster gains ${amt} ATK until the end of the Battle Phase.',
    condition: (g) => g.monsters('both').some((h) => !h.raw.faceDown),
    operation: async (g) => {
      const pool = g.monsters('both').filter((h) => !h.raw.faceDown);
      if (!pool.length) return;
      const ts = await g.selectCards({ from: pool, min: 1, max: 1, title: 'Boost 1 monster' });
      if (ts.length) g.modifyStat(ts[0], { atk: ${amt} }, { duration: 'end_turn' });
    },
  });`, `When a monster attacks: 1 face-up monster gains ${amt} ATK.`, false);
    }

    // ---- Crossout Designator ----
    if (out.length === 0 && /declare 1 card name; banish 1 of that declared card from your main deck/.test(d)) {
      T(out, 'activate', `c.activate({
    speed: 3,
    description: 'Negate an opponent activation and banish every card with the same name from your Deck (Crossout approximation).',
    condition: (g) => !!g.chainLink && g.chainLink.player !== g.player,
    operation: (g) => {
      const nm = g.chainLink.card ? g.chainLink.card.name.toLowerCase() : '';
      g.negate(g.chainLink, { destroy: false });
      const same = g.deck(g.player).filter((h) => h.name.toLowerCase() === nm);
      if (same.length) g.banish(same);
    },
  });`, 'Negate opponent activation + banish same-name cards from your Deck.', true);
    }

    // ---- Forbidden Droplet ----
    if (out.length === 0 && /send any number of other cards from your hand and\/or field to the gy/.test(d)) {
      T(out, 'quick', `c.quick({
    description: 'Send 1 card from your hand to the GY: negate the effects of 1 Effect Monster your opponent controls until the end of this turn (approximation).',
    condition: (g) => !!g.chainLink && g.chainLink.player !== g.player && g.hand(g.player).length > 0,
    cost: async (g) => {
      const hs = await g.selectCards({ from: g.hand(g.player), min: 1, max: 1, title: 'Send 1 card from your hand to the GY' });
      if (!hs.length) return false;
      g.sendToGrave(hs[0], { reason: 'cost' });
    },
    operation: async (g) => {
      const pool = g.monsters(${OPPO}).filter((h) => !h.raw.faceDown && h.isEffect());
      if (!pool.length) return;
      const ts = await g.selectCards({ from: pool, min: 1, max: 1, title: 'Negate 1 monster\\'s effects' });
      if (ts.length) g.addProp(ts[0], 'negated_effects', { duration: 'end_turn' });
    },
  });`, 'Send 1 card from hand to GY: negate 1 opponent Effect Monster (end of turn).', true);
    }

    // ---- My Friend Purrely / reveal-3 search ----
    if (out.length === 0 && /reveal 3 "([\w -]+?)" cards from your deck/.test(d)) {
      const kw = d.match(/reveal 3 "([\w -]+?)" cards from your deck/)[1].toLowerCase();
      T(out, 'activate', `c.activate({
    description: 'Pay 500 LP: add 1 "${kw}" card from your Deck to your hand (reveal-3 approximation).',
    condition: (g) => g.lp(g.player) > 500 && g.deck(g.player).some((h) => h.name.toLowerCase().includes(${esc(kw)})),
    cost: (g) => { g.damage(g.player, 500, { reason: 'cost' }); },
    operation: async (g) => {
      const pool = g.deck(g.player).filter((h) => h.name.toLowerCase().includes(${esc(kw)}));
      if (!pool.length) return;
      const ts = await g.selectCards({ from: pool, min: 1, max: 1, title: 'Add 1 card to your hand' });
      if (ts.length) { g.toHand(ts); g.shuffle(g.player); }
    },
  });`, `Pay 500 LP: add 1 "${kw}" card from your Deck to your hand.`, true);
    }

    // ---- Offerings to the Doomed covered by target destroy; Set Rotation / Anti-Spell / Creature Swap / Soul Exchange / Toon World / Multirole / Triple Tactics Thrust ----
    if (out.length === 0 && /activate this card by paying (\d+) lp/.test(d)) {
      const pay = n(d.match(/activate this card by paying (\d+) lp/)[1]);
      T(out, 'activate', `c.activate({
    stays: true,
    description: 'Activate by paying ${pay} LP.',
    condition: (g) => g.lp(g.player) > ${pay},
    cost: (g) => { g.damage(g.player, ${pay}, { reason: 'cost' }); },
    operation: (g) => {},
  });`, `Activate by paying ${pay} LP (Toon World).`, true);
    }
    if (out.length === 0 && /you can target 1 other card you control; send that card to the gy/.test(d)) {
      T(out, 'ignition', `c.ignition({
    range: ['spell'],
    description: 'Once per turn: target 1 other card you control; send it to the GY.',
    condition: (g) => g.cards({ player: g.player, location: ['monster', 'spell', 'field'] }).filter((h) => h.uid !== g.card?.uid).length > 0,
    limit: { count: 1 },
    operation: async (g) => {
      const pool = g.cards({ player: g.player, location: ['monster', 'spell', 'field'] }).filter((h) => h.uid !== g.card?.uid);
      if (!pool.length) return;
      const ts = await g.selectCards({ from: pool, min: 1, max: 1, title: 'Send 1 of your cards to the GY' });
      if (ts.length) g.sendToGrave(ts);
    },
  });`, 'Once per turn: send 1 other card you control to the GY.', true);
    }
    if (out.length === 0 && /set 1 normal spell\/trap directly from your deck/.test(d)) {
      T(out, 'activate', `c.activate({
    speed: 2,
    description: 'Add 1 Normal Spell/Trap from your Deck to your hand (Set-from-Deck approximated).',
    condition: (g) => g.deck(g.player).some((h) => (h.isSpell() || h.isTrap())),
    operation: async (g) => {
      const pool = g.deck(g.player).filter((h) => (h.isSpell() && h.isNormal()) || h.isTrap());
      if (!pool.length) return;
      const ts = await g.selectCards({ from: pool, min: 1, max: 1, title: 'Take 1 Normal Spell/Trap' });
      if (ts.length) { g.toHand(ts); g.shuffle(g.player); }
    },
  });`, 'Take 1 Normal Spell/Trap from your Deck to your hand.', true);
    }
// ---- unenforceable -> placeholder (Creature Swap / Soul Exchange / Set Rotation / Anti-Spell) ----
    if (out.length === 0 && /switches control of those monsters|you must tribute that target, as if you controlled it|set 2 field spells with different names|both players must set spell cards before activating them/.test(d)) {
      T(out, 'continuous', `c.continuous({ range: ['spell'], props: [], description: ${esc(card.desc)} });`, 'Printed text only (control/set rules not simulatable).', true);
    }
    return out;
  }
}

/** Generic fallback: assign every remaining card its closest impactful approximation. */
function fallbackEffects(card) {
  const d = (card.desc || '').toLowerCase();
  const type = card.type || '';
  const isSpell = type === 'Spell Card';
  const isTrap = type === 'Trap Card';
  const isMonster = type.includes('Monster');
  const out = [];
  const A = (code, desc) => (isMonster ? T(out, 'ignition', code, desc, true) : T(out, 'activate', code, desc, true));

  if (/destroy/.test(d)) {
    A(`c.${isMonster ? 'ignition' : 'activate'}({
    ${isTrap ? 'speed: 2,' : ''}
    description: "Destroy the opponent's strongest face-up monster (approximation of the printed text).",
    condition: (g) => g.monsters(${OPPO}).filter((h) => !h.raw.faceDown).length > 0,
    ${isMonster ? 'limit: { count: 1 },' : ''}
    operation: (g) => { const t = ${STRONGEST_OPP}; if (t) g.destroy(t); },
  });`, "Destroy the opponent's strongest face-up monster (approximation).");
    return out;
  }
  if (/banish/.test(d)) {
    A(`c.${isMonster ? 'ignition' : 'activate'}({
    ${isTrap ? 'speed: 2,' : ''}
    description: "Banish 1 card from your opponent's GY (approximation of the printed text).",
    condition: (g) => g.grave(${OPPO}).length > 0,
    ${isMonster ? 'limit: { count: 1 },' : ''}
    operation: (g) => { const gs = g.grave(${OPPO}); if (gs.length) g.banish(gs[gs.length - 1]); },
  });`, "Banish 1 card from your opponent's GY (approximation).");
    return out;
  }
  if (/draw \d+ card/.test(d)) {
    const cnt = n(d.match(/draw (\d+) card/)[1]);
    A(`c.${isMonster ? 'ignition' : 'activate'}({
    ${isTrap ? 'speed: 2,' : ''}
    description: 'Draw ${cnt} card${cnt > 1 ? 's' : ''} (approximation of the printed text).',
    condition: (g) => g.canDraw(g.player, ${cnt}),
    ${isMonster ? 'limit: { count: 1 },' : ''}
    operation: (g) => { g.draw(g.player, ${cnt}); },
  });`, `Draw ${cnt} card${cnt > 1 ? 's' : ''} (approximation).`);
    return out;
  }
  if (/special summon/.test(d)) {
    A(`c.${isMonster ? 'ignition' : 'activate'}({
    ${isTrap ? 'speed: 2,' : ''}
    description: 'Special Summon 1 monster from your GY (approximation of the printed text).',
    condition: (g) => g.freeMonsterZones(g.player) > 0 && g.grave(g.player).some((h) => h.isMonster()${isMonster ? ' && h.uid !== g.card?.uid' : ''}),
    ${isMonster ? 'limit: { count: 1 },' : ''}
    operation: async (g) => {
      const pool = g.grave(g.player).filter((h) => h.isMonster()${isMonster ? ' && h.uid !== g.card?.uid' : ''});
      if (!pool.length) return;
      const ts = await g.selectCards({ from: pool, min: 1, max: 1, title: 'Special Summon 1 monster from your GY' });
      if (ts.length) g.specialSummon(ts[0]);
    },
  });`, 'Special Summon 1 monster from your GY (approximation).');
    return out;
  }
  if (/negate/.test(d)) {
    T(out, 'activate', `c.activate({
    speed: 3,
    description: "Negate an opponent's card/effect activation (approximation of the printed text).",
    condition: (g) => !!g.chainLink && g.chainLink.player !== g.player,
    operation: (g) => { g.negate(g.chainLink, { destroy: false }); },
  });`, "Negate an opponent's activation (approximation).");
    return out;
  }
  if (/cannot attack|cannot declare an attack/.test(d)) {
    T(out, 'continuous', `c.continuous({ props: ['cannot_attack'], appliesTo: (g, t) => g.monsters(${OPPO}).some((h) => h.uid === t.uid), description: ${esc(card.desc)} });`,
      'Opponent monsters cannot attack (approximation).');
    return out;
  }
  if (/cannot be destroyed/.test(d)) {
    T(out, 'continuous', `c.continuous({ props: ['indestructible_battle', 'indestructible_effect'], appliesTo: (g, t) => t.uid === ${SELF_UID}, description: ${esc(card.desc)} });`,
      'This card cannot be destroyed (approximation).');
    return out;
  }
  if (/gains \d+ atk/.test(d)) {
    const amt = n(d.match(/gains (\d+) atk/)[1]);
    T(out, 'continuous', `c.continuous({ stat: { atk: ${amt} }, appliesTo: (g, t) => t.uid === ${SELF_UID}, description: ${esc(card.desc)} });`,
      `This card gains ${amt} ATK (approximation).`);
    return out;
  }
  if (/inflict (\d+) damage/.test(d)) {
    const amt = n(d.match(/inflict (\d+) damage/)[1]);
    A(`c.${isMonster ? 'ignition' : 'activate'}({
    ${isTrap ? 'speed: 2,' : ''}
    description: 'Inflict ${amt} damage to your opponent (approximation of the printed text).',
    ${isMonster ? 'limit: { count: 1 },' : ''}
    operation: (g) => { g.damage(${OPPO}, ${amt}); },
  });`, `Inflict ${amt} damage (approximation).`);
    return out;
  }
  if (/return .*to the hand|to your opponent'?s hand/.test(d)) {
    A(`c.${isMonster ? 'ignition' : 'activate'}({
    ${isTrap ? 'speed: 2,' : ''}
    description: 'Return 1 opponent monster to the hand (approximation of the printed text).',
    condition: (g) => g.monsters(${OPPO}).length > 0,
    ${isMonster ? 'limit: { count: 1 },' : ''}
    operation: (g) => { const t = ${STRONGEST_OPP_ANY}; if (t) g.toHand(t); },
  });`, 'Return 1 opponent monster to the hand (approximation).');
    return out;
  }
  if (/change .*position|to defense/.test(d)) {
    A(`c.${isMonster ? 'ignition' : 'activate'}({
    ${isTrap ? 'speed: 2,' : ''}
    description: 'Change the strongest opponent monster to Defense Position (approximation of the printed text).',
    condition: (g) => g.monsters(${OPPO}).filter((h) => h.inAttackPosition()).length > 0,
    ${isMonster ? 'limit: { count: 1 },' : ''}
    operation: (g) => { const t = ${STRONGEST_OPP}; if (t) g.changePosition(t, 'defense'); },
  });`, 'Change 1 opponent monster to Defense Position (approximation).');
    return out;
  }
  // last resort: printed text only, no game effect (harmless continuous placeholder)
  T(out, 'continuous', `c.continuous({ props: [], description: ${esc(card.desc)} });`, 'Printed text only (no similar effect available).', true);
  return out;
}

// ------------------------------------------------------------------ main
export { parseEffects, fallbackEffects };
if (process.env.GEN_RUN === '0') { /* dry mode */ } else
rmSync(GEN_DIR, { recursive: true, force: true });
mkdirSync(GEN_DIR, { recursive: true });

let skippedVanilla = 0;
const unmatched = [];
for (const card of data) {
  if (handWritten.has(card.id)) continue;
  const desc = card.desc || '';
  const type = card.type || '';
  const isMonster = type.includes('Monster');
  const flavorOnly = isMonster && ['normal', 'normal_pendulum'].includes(card.frameType);
  const placeholder = /^this card is used as a placeholder/.test(desc.toLowerCase());
  if (flavorOnly || placeholder || !desc) { skippedVanilla++; continue; }
  let effects = parseEffects(card);
  if (!effects.length) {
    effects = fallbackEffects(card);
    unmatched.push(card.id + ' ' + card.name + ' [' + card.type + ']');
  }
  if (effects.length) {
    const body = effects.map((e) => e.code).join('\n    ');
    const src = `// GENERATED by scripts/generate-effect-scripts.js - effect parsed from the printed text (auto-target/approximations where needed)
import { defineCard } from '../../../scripting/define.js';

export default defineCard(${card.id}, (c) => {
    ${body}
}, { name: ${JSON.stringify(card.name)} });
`;
    writeFileSync(join(GEN_DIR, `${card.id}.js`), src);
    meta[card.id] = { name: card.name, effects: effects.map((e) => ({ kind: e.kind, description: e.description, approx: e.approx })) };
    generated++;
  }
}

writeFileSync(join(GEN_DIR, 'meta.json'), JSON.stringify(meta));

// syntax-check every generated module (strip the import; vm.Script gives a clear error)
let bad = 0;
for (const f of readdirSync(GEN_DIR).filter((f) => f.endsWith('.js'))) {
  const src = readFileSync(join(GEN_DIR, f), 'utf8')
    .replace(/^import .*$/m, 'const defineCard = 0;')
    .replace(/^export default /m, 'const __generated_card__ = ');
  try { new vm.Script(src); } catch (e) { console.error(`✗ syntax ${f}: ${e.message}`); bad++; }
}
if (bad) { process.exit(1); }

const approxCards = Object.values(meta).filter((m) => m.effects.some((e) => e.approx)).length;
console.log(`Generated ${generated} card scripts in src/game/scripts/gen (${skippedVanilla} vanilla/hand-written-elsewhere)`);
console.log(`Approximation-based cards: ${approxCards}/${generated}`);
console.log('Pattern hits:', JSON.stringify(patternHits));
if (unmatched.length) {
  console.log(`\nFallback (closest-approximation) used for ${unmatched.length}:`);
  for (const u of unmatched) console.log('  ' + u);
}

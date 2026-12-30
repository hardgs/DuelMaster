// Runtime for text-compiled card effects. Reads the effect IR written by scripts/compile-effects.mjs
// (src/game/scripts/effects.json) and turns every card into the same effect templates the Lua
// scripts produce (activate / ignition / quick / trigger / continuous). Hand-written Lua scripts
// always win: the registry only registers IR cards that have no Lua script.
//
// IR shapes (see scripts/effect-compiler/):
//   effect  { kind, range?, event?, who?, phase?, reason?, mandatory?, opt?, speed?, cond?, costs?, target?, ops?, cont?, desc }
//   filter  { where, who, kind, faceUp?, pos?, race?, attribute?, names?, exclude?, level?, levelMin/Max?, atk?, atkMin/Max?, isNormal?, typeInc?, ... }
//   sel     { t:'target'|'self'|'event'|'chainCard'|'equipped' } | { t:'cards', who, where, filter, n } | { t:'search', who, where, filter, n } | { t:'deckTop', n }
//   cond    { t:'and', c } | { t:'control'|'hand'|'lp'|'lpCompare'|'zoneCount'|'selfLocation'|'selfPos'|'selfSummoned'|'chain'|'attack'|'phase'|'phaseEnd'|'event'|'equipped'|'selfOnField', ... }
//   op      { op:'draw'|'mill'|'millBanish'|'damage'|'heal'|'halveLp'|'setLp'|'destroy'|'banish'|'toHand'|'toDeck'|'toGrave'|'discard'|'discardRandom'|'add'|'summon'|'stat'|'setStat'|'addProp'|'negate'|'negateAttack'|'changePos'|'lock'|'noBattleDamage'|'lookDeck'|'revealHand'|'shuffle'|'equip'|'attach'|'pendulumSet'|'noop', ... }
import { defineCard } from './define.js';
import { CardLocation } from '../../websocket/protobuf.js';
import { LOC } from './api.js';

// ------------------------------------------------------------------------------- players & filters
const playerOf = (g, who) => (who === 'opponent' ? g.opponent : g.player);
const playersOf = (g, who) => (who === 'both' ? [g.player, g.opponent] : [playerOf(g, who)]);

const KIND_OK = {
  spelltrap: (h) => h.isSpell() || h.isTrap(),
  spell: (h) => h.isSpell(),
  trap: (h) => h.isTrap(),
  monster: (h) => h.isMonster(),
  any: () => true,
};

/** Does a card handle match a filter IR? (placement fields are checked by `cardsOf`) */
export function matches(filter, h, g) {
  if (!filter) return true;
  const f = filter;
  if (f.kind && !(KIND_OK[f.kind] || KIND_OK.any)(h)) return false;
  if (f.faceUp !== undefined && h.faceUp !== f.faceUp) return false;
  if (f.pos && h.position !== f.pos) return false;
  if (f.race && h.race !== f.race) return false;
  if (f.attribute && h.attribute !== f.attribute) return false;
  if (f.names && !f.names.some((n) => h.name.toLowerCase().includes(n))) return false;
  if (f.exclude && h.name.toLowerCase().includes(f.exclude)) return false;
  if (f.level !== undefined && h.level !== f.level) return false;
  if (f.levelMax !== undefined && h.level > f.levelMax) return false;
  if (f.levelMin !== undefined && h.level < f.levelMin) return false;
  if (f.atk !== undefined && h.baseAtk !== f.atk) return false;
  if (f.atkMax !== undefined && h.baseAtk > f.atkMax) return false;
  if (f.atkMin !== undefined && h.baseAtk < f.atkMin) return false;
  if (f.isNormal && !h.isNormal()) return false;
  if (f.isEffect && !h.isEffect()) return false;
  if (f.typeInc && !h.typeIncludes(f.typeInc)) return false;
  if (f.nonTuner && h.isTuner()) return false;
  if (f.isFusion && !h.isFusion()) return false;
  if (f.isSynchro && !h.isSynchro()) return false;
  if (f.isXyz && !h.isXyz()) return false;
  if (f.isLink && !h.isLink()) return false;
  if (f.isRitual && !h.isRitual()) return false;
  if (f.isToken && !h.typeIncludes('Token')) return false;
  if (f.excludeSelf && g.card && h.uid === g.card.uid) return false;
  return true;
}

const WHERE = {
  monster: (g, p, f) => g.monsters(p, (h) => matches(f, h, g)),
  spelltrap: (g, p, f) => g.spellTraps(p, (h) => matches(f, h, g)),
  field: (g, p, f) => [...g.monsters(p, (h) => matches(f, h, g)), ...g.spellTraps(p, (h) => matches(f, h, g))],
  hand: (g, p, f) => g.hand(p, (h) => matches(f, h, g)),
  grave: (g, p, f) => g.grave(p, (h) => matches(f, h, g)),
  banished: (g, p, f) => g.banished(p, (h) => matches(f, h, g)),
  deck: (g, p, f) => g.deck(p, (h) => matches(f, h, g)),
  extra: (g, p, f) => g.extraDeck(p, (h) => matches(f, h, g)),
};

/** All handles of a selector's placement that match its filter (no amount handling). */
export function candidates(sel, g) {
  // {t:'target'} = the targets already chosen; {t:'target', where, who, filter} = the target CLAUSE (cards that may be chosen)
  if (sel.t === 'target' && !sel.where) return g.targets;
  if (sel.t === 'self') return g.card ? [g.card] : [];
  if (sel.t === 'event') return g.eventCards;
  if (sel.t === 'chainCard') return g.chainLink?.card ? [g.chainLink.card] : [];
  if (sel.t === 'equipped') { const uid = g.flag(g.card, 'equip'); const h = g.find(uid); return h && h.onField ? [h] : []; }
  if (sel.t === 'deckTop') return g.deckTop(g.player, sel.n || 1);
  const f = { ...(sel.filter || {}) };
  const out = [];
  for (const p of playersOf(g, sel.who || f.who || 'both')) out.push(...(WHERE[sel.where] || WHERE.field)(g, p, f));
  return out;
}

/** Resolves a selector to at most `n` cards, asking the player when there is a choice. */
export async function pick(g, sel, title) {
  const pool = candidates(sel, g);
  if (!pool.length) return [];
  const n = sel.n || { min: 1, max: 1 };
  const min = Math.min(n.min ?? 1, pool.length), max = Math.min(n.max ?? 1, pool.length);
  if (max >= pool.length && n.all) return pool;
  if (min === max && min === pool.length) return pool;
  return g.selectCards({ from: pool, min, max, title: title || 'Select cards' });
}

// ----------------------------------------------------------------------------------------- conditions
const num = (v) => (typeof v === 'number' ? v : 0);
const cmp = (a, op, b) => (op === '<=' ? a <= b : op === '>=' ? a >= b : op === '<' ? a < b : op === '>' ? a > b : a === b);

/** Evaluates a condition IR (synchronous, like the Lua `condition` functions). */
export function checkCond(cond, g, ev) {
  if (!cond) return true;
  ev = ev || g.event;
  const me = g.player, opp = g.opponent;
  switch (cond.t) {
    case 'and': return cond.c.every((c) => checkCond(c, g, ev));
    case 'or': return cond.c.some((c) => checkCond(c, g, ev));
    case 'selfOnField': return !!g.card && g.card.onField && g.card.faceUp;
    case 'selfLocation': return !!g.card && g.card.location === cond.where;
    case 'selfPos': return !!g.card && g.card.position === cond.pos;
    case 'selfSummoned': return !!g.card && (cond.how === 'special' ? g.card.summonedThisTurn || true : true);
    case 'selfTargeted': return true; // no targeting event exists in the engine
    case 'equipped': { const uid = g.flag(g.card, 'equip'); const h = g.find(uid); return !!(h && h.onField); }
    case 'lp': return cmp(g.lp(playerOf(g, cond.who)), cond.op, num(cond.n));
    case 'lpCompare': return cmp(g.lp(me), cond.op, g.lp(opp));
    case 'hand': return cmp(g.hand(playerOf(g, cond.who)).length, cond.op, num(cond.n));
    case 'zoneCount': { const p = playerOf(g, cond.who); const c = cond.where === 'deck' ? g.deckCount(p) : cond.where === 'hand' ? g.hand(p).length : cond.where === 'grave' ? g.grave(p).length : g.banished(p).length; return cmp(c, cond.op, num(cond.n)); }
    case 'control': {
      const p = playerOf(g, cond.who);
      const f = { ...(cond.filter || {}) };
      const where = ['monster', 'spelltrap', 'field', 'hand', 'grave', 'banished', 'deck', 'extra'].includes(f.where) ? f.where : 'field';
      const list = (WHERE[where] || WHERE.field)(g, p, { ...f, excludeSelf: cond.excludeSelf });
      const cnt = list.length;
      return cnt >= (cond.n?.min ?? 1) && cnt <= (cond.n?.max ?? 99);
    }
    case 'controlCompare': {
      const a = g.monsters(playerOf(g, cond.who)).length, b = g.monsters(cond.who === 'me' ? g.opponent : g.player).length;
      return cond.op === '>' ? a > b : a < b;
    }
    case 'chain': {
      const l = g.chainLink;
      if (!l) return false;
      if (cond.who === 'opponent' && l.player === g.player) return false;
      if (cond.who === 'me' && l.player !== g.player) return false;
      if (cond.kind === 'spell' && !l.card.isSpell()) return false;
      if (cond.kind === 'trap' && !l.card.isTrap()) return false;
      if (cond.kind === 'monster' && !l.card.isMonster()) return false;
      return true;
    }
    case 'attack': { const a = g.attack; if (!a) return false; return cond.who === 'opponent' ? a.player !== g.player : true; }
    case 'phase': return g.phase === cond.phase && (cond.who === 'opponent' ? !g.isMyTurn : cond.who === 'me' ? g.isMyTurn : true);
    case 'phaseEnd': return true;
    case 'event': {
      if (!ev) return false;
      if (cond.event && ![].concat(cond.event).includes(ev.name)) return false;
      if (cond.reason && ev.reason !== cond.reason) return false;
      if (cond.who === 'opponent' && ev.player === g.player) return false;
      if (cond.who === 'me' && ev.player !== undefined && ev.player !== g.player) return false;
      return true;
    }
    case 'unknown': return true;
    default: return true;
  }
}

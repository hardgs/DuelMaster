// Costs, resolution operations and the effect builder of the text-compiled runtime (see ir.js).
import { defineCard } from './define.js';
import { matches, candidates, pick, checkCond } from './ir.js';

const playerOf = (g, who) => (who === 'opponent' ? g.opponent : g.player);

// ------------------------------------------------------------------------------------------------ costs
/** Pays a cost IR. Returns false (or throws 'cancelled') when the player backs out. */
export async function payCost(g, cost) {
  const me = g.player;
  switch (cost.op) {
    case 'noop': return true;
    case 'tributeSelf': g.sendToGrave([g.card], { reason: 'tribute' }); return true;
    case 'discardSelf': g.discard([g.card], { reason: 'cost' }); return true;
    case 'banishSelf': g.banish([g.card]); return true;
    case 'revealSelf': g.reveal([g.card]); return true;
    case 'sendSelfGrave': g.sendToGrave([g.card], { reason: 'cost' }); return true;
    case 'destroySelf': g.destroy([g.card]); return true;
    case 'toDeckSelf': g.toDeck([g.card], { position: 'shuffle' }); return true;
    case 'detach': {
      const mats = (g.card.raw.materials || []).map((id) => g.find(id)).filter(Boolean);
      if (mats.length < cost.n) return false;
      for (const m of mats.slice(0, cost.n)) { g.card.raw.materials = g.card.raw.materials.filter((id) => id !== m.raw.instanceId); g.sendToGrave([m]); }
      return true;
    }
    case 'payLp': if (g.lp(me) < cost.n) return false; g.damage(me, cost.n, { reason: 'cost' }); return true;
    case 'payLpHalf': g.damage(me, Math.floor(g.lp(me) / 2), { reason: 'cost' }); return true;
    case 'damageSelf': if (g.lp(me) <= cost.n) return false; g.damage(me, cost.n, { reason: 'cost' }); return true;
    case 'discard': {
      const pool = g.hand(me, (h) => matches(cost.filter || {}, h, g) && h.uid !== g.card?.uid);
      const picked = await g.selectCards({ from: pool, min: cost.n, max: cost.n, title: `Discard ${cost.n} card(s)` });
      if (picked.length < cost.n) return false;
      g.discard(picked, { reason: 'cost' });
      return true;
    }
    case 'tribute': {
      const pool = g.monsters(me, (h) => matches(cost.filter || {}, h, g));
      const picked = await g.selectCards({ from: pool, min: cost.n, max: cost.n, title: `Tribute ${cost.n} monster(s)` });
      if (picked.length < cost.n) return false;
      g.sendToGrave(picked, { reason: 'tribute' });
      return true;
    }
    case 'banishFrom': case 'destroyFrom': case 'sendFrom': {
      const where = cost.from === 'grave' ? 'grave' : cost.from === 'hand' ? 'hand' : 'field';
      const pool = candidates({ t: 'cards', who: 'me', where, filter: { ...(cost.filter || {}), excludeSelf: where === 'hand' } }, g);
      const picked = await g.selectCards({ from: pool, min: cost.n, max: cost.n, title: `${cost.op === 'banishFrom' ? 'Banish' : cost.op === 'destroyFrom' ? 'Destroy' : 'Send'} ${cost.n} card(s) from your ${where === 'grave' ? 'GY' : where}` });
      if (picked.length < cost.n) return false;
      if (cost.op === 'banishFrom') g.banish(picked);
      else if (cost.op === 'destroyFrom') g.destroy(picked);
      else g.sendToGrave(picked, { reason: 'cost' });
      return true;
    }
    default: return true;
  }
}

// --------------------------------------------------------------------------------------------------- ops
/** Runs one resolution op. */
export async function runOp(g, op) {
  if (!op || op.op === 'noop') return;
  const me = g.player, opp = g.opponent;
  const sel = op.sel || { t: 'self' };
  switch (op.op) {
    case 'draw': for (const p of op.who === 'both' ? [me, opp] : [playerOf(g, op.who)]) { if (g.canDraw(p, op.n)) g.draw(p, op.n); } return;
    case 'mill': g.mill(playerOf(g, op.who), op.n); return;
    case 'millBanish': { const top = g.deckTop(me, op.n); if (top.length < op.n) return; g.banish(top, { faceDown: true }); return; }
    case 'damage': g.damage(playerOf(g, op.who), op.n); return;
    case 'heal': g.heal(playerOf(g, op.who), op.n); return;
    case 'halveLp': { const p = playerOf(g, op.who); g.setLP(p, Math.floor(g.lp(p) / 2)); return; }
    case 'setLp': g.setLP(playerOf(g, op.who), op.value); return;
    case 'destroy': g.destroy(await pick(g, sel, 'Choose cards to destroy')); return;
    case 'banish': g.banish(await pick(g, sel, 'Choose cards to banish'), { faceDown: !!op.faceDown }); return;
    case 'toHand': g.toHand(await pick(g, sel, 'Choose cards to return to the hand')); return;
    case 'toDeck': g.toDeck(await pick(g, sel, 'Choose cards to return to the Deck'), { position: op.pos || 'shuffle' }); return;
    case 'toGrave': g.sendToGrave(await pick(g, sel, 'Choose cards to send to the GY')); return;
    case 'toExtra': g.toExtraDeck(await pick(g, sel)); return;
    case 'discard': { const pool = g.hand(me, (h) => matches(op.filter || {}, h, g) && h.uid !== g.card?.uid); g.discard(await g.selectCards({ from: pool, min: op.n, max: op.n, title: `Discard ${op.n} card(s)` }), { reason: 'discard' }); return; }
    case 'discardRandom': {
      const p = playerOf(g, op.who);
      if (op.who === 'me') { const pool = g.hand(me); g.discard(await g.selectCards({ from: pool, min: op.n, max: op.n, title: `Discard ${op.n} card(s)` }), { reason: 'discard' }); return; }
      const hand = [...g.hand(p)];
      for (let i = 0; i < op.n && hand.length; i++) { const k = Math.floor(Math.random() * hand.length); g.discard([hand.splice(k, 1)[0]], { reason: 'discard' }); }
      return;
    }
    case 'add': {
      const pool = candidates(sel, g);
      if (!pool.length) return;
      const picked = await pick(g, sel, 'Choose a card to add to your hand');
      if (!picked.length) return;
      g.toHand(picked);
      g.reveal(picked);
      if (sel.where === 'deck' || sel.t === 'deckTop') g.shuffle(me);
      return;
    }
    case 'summon': {
      if (op.unequip) { g.specialSummon(g.card, { position: 'attack' }); return; }
      const pool = candidates(sel, g);
      const pickable = pool.filter((h) => h.location !== 'monster');
      if (!pickable.length || g.freeMonsterZones(me) === 0) return;
      const chosen = await g.selectCards({ from: pickable, min: Math.min(sel.n?.min || 1, pickable.length, g.freeMonsterZones(me)), max: Math.min(sel.n?.max || 1, pickable.length, g.freeMonsterZones(me)), title: 'Choose a monster to Special Summon' });
      for (const h of chosen) if (g.freeMonsterZones(me) > 0) g.specialSummon(h, { position: op.pos || 'attack' });
      return;
    }
    case 'stat': for (const h of await pick(g, sel)) g.modifyStat(h, { atk: op.atk || 0, def: op.def || 0 }, { duration: op.dur || 'end_turn' }); return;
    case 'setStat': for (const h of await pick(g, sel)) g.modifyStat(h, op.key === 'def' ? { setDef: op.value } : { setAtk: op.value }, { duration: 'permanent' }); return;
    case 'addProp': { const cards = await pick(g, sel); for (const h of cards) { g.addProp(h, op.prop, { duration: op.dur || 'end_turn' }); if (op.prop2) g.addProp(h, op.prop2, { duration: op.dur || 'end_turn' }); } return; }
    case 'negate': g.negate(g.chainLink, { destroy: !!op.destroy }); if (op.then) await runOp(g, op.then); return;
    case 'negateAttack': g.negateAttack(); return;
    case 'changePos': {
      for (const h of await pick(g, sel)) {
        if (op.pos === 'facedown') { if (h.isMonster()) g.changePosition(h, 'facedown'); continue; }
        if (op.pos === 'toggle') g.changePosition(h, h.inAttackPosition() ? 'defense' : 'attack');
        else g.changePosition(h, op.pos);
      }
      return;
    }
    case 'lock': {
      const targets = op.who === 'both' ? [me, opp] : [playerOf(g, op.who)];
      for (const p of targets) {
        if (op.kind === 'summon') { g.duel.summonLock = { ...(g.duel.summonLock || {}), [p]: g.duel.turnNumber }; continue; }
        for (const h of [...g.hand(p), ...g.spellTraps(p), ...g.monsters(p)]) {
          if (op.kind === 'spell' && !h.isSpell()) continue;
          if (op.kind === 'trap' && !h.isTrap()) continue;
          if (op.kind === 'monster' && !h.isMonster()) continue;
          g.addProp(h, 'cannot_activate', { duration: op.dur || 'end_turn' });
        }
      }
      return;
    }
    case 'noBattleDamage': g.noBattleDamage(playerOf(g, op.who)); return;
    case 'lookDeck': {
      const top = g.deckTop(me, op.n);
      if (!top.length) return;
      const pool = op.filter ? top.filter((h) => matches(op.filter, h, g)) : top;
      const chosen = pool.length ? await g.selectCards({ from: pool, min: Math.min(op.add || 1, pool.length), max: Math.min(op.add || 1, pool.length), title: 'Choose card(s) to add to your hand' }) : [];
      const ids = new Set(chosen.map((h) => h.uid));
      g.reveal(top);
      g.toHand(chosen);
      for (const h of top.filter((h) => !ids.has(h.uid))) g.toDeck(h, { position: 'top' });
      return;
    }
    case 'revealHand': g.reveal(g.hand(playerOf(g, op.who))); return;
    case 'shuffle': g.shuffle(me); return;
    case 'equip': {
      let target = g.targets[0];
      if (!target) { const pool = g.monsters('both', (h) => h.faceUp); [target] = await g.selectCards({ from: pool, min: 1, max: 1, title: 'Choose a monster to equip' }); }
      if (!target) { g.destroy([g.card]); return; }
      g.setFlag(g.card, 'equip', target.uid);
      return;
    }
    case 'attach': { const t = g.targets[0]; if (t) { t.raw.materials = [...(t.raw.materials || []), g.card.raw.instanceId]; g.duel.detach(g.card.raw); } return; }
    case 'pendulumSet': return g.duel.placeInPendulumZone(g.card.raw, me);
    default: return;
  }
}

// ---------------------------------------------------------------------------------------------- builder
const RANGE_ALIAS = { pendulum: 'spell' };
const normRange = (r) => (r ? r.map((x) => RANGE_ALIAS[x] || x) : undefined);

/** Builds a `defineCard` script from one IR entry. */
export function defineFromIR(ir) {
  const effects = ir.effects || [];
  const equip = effects.some((e) => (e.ops || []).some((o) => o.op === 'equip') || (e.cont && e.cont.appliesTo?.t === 'equipped'));
  return defineCard(ir.id, (c) => {
    for (const e of effects) {
      const desc = e.desc || '';
      const range = normRange(e.range);
      const limit = e.opt ? { count: e.opt.count || 1, per: e.opt.per || 'turn', scope: e.opt.scope || 'name', ...(e.opt.group ? { group: e.opt.group } : {}) } : null;
      // which card a TRIGGER is about: the card itself (default), the card that caused the event ('by'), the attacker
      const selfEvent = e.kind !== 'trigger' ? null : e.self === 'by' ? 'by' : e.self === 'attacker' ? 'attacker' : e.self === 'equipped' ? 'equipped' : e.self === false ? null : 'card';
      // which card a trigger is about: itself, the card that caused the event, the attacker, or the monster this card is bound to
      const selfOk = (g) => {
        if (!selfEvent) return true;
        const ev = g.event; const s = g.card;
        if (!ev || !s) return false;
        if (selfEvent === 'equipped') { const uid = g.flag(s, 'equip'); return !!uid && g.eventCard?.uid === uid; }
        const h = selfEvent === 'by' ? ev.by : selfEvent === 'attacker' ? ev.attacker : g.eventCard;
        return !!h && h.uid === s.uid;
      };
      const cond = (g) => selfOk(g) && checkCond(e.cond, g);
      if (e.kind === 'continuous') {
        const k = e.cont || {};
        const sel = k.appliesTo || { t: 'self' };
        const appliesTo = (g, t) => {
          if (k.cond && !checkCond(k.cond, g)) return false;
          if (sel.t === 'self') return g.card && t.uid === g.card.uid;
          if (sel.t === 'equipped') return g.flag(g.card, 'equip') === t.uid;
          return candidates(sel, g).some((h) => h.uid === t.uid);
        };
        if (k.lock) { const kind = k.lock.kind === 'all' ? 'all' : k.lock.kind; if (kind !== 'summon') c.continuous({ range: ['monster', 'spell', 'field'], props: [`lock_${kind}`], description: desc }); continue; }
        const props = k.props || [];
        const stat = k.stat ? { ...k.stat, ...(k.per ? { atk: (g, t) => (k.stat.atk || 0) * countPer(k.per, g), def: (g, t) => (k.stat.def || 0) * countPer(k.per, g) } : {}) } : null;
        c.continuous({ ...(range ? { range } : {}), ...(stat ? { stat } : {}), ...(props.length ? { props } : {}), appliesTo, description: desc });
        continue;
      }
      // trigger filters (whose event, why, which phase) become part of the condition
      const trigConds = [];
      if (e.event) trigConds.push({ t: 'event', event: e.event, reason: e.reason || null, who: e.who || null });
      if (e.phase) trigConds.push({ t: 'phase', phase: e.phase, who: e.who || null });
      if (e.cond) trigConds.push(e.cond);
      const fullCond = trigConds.length ? (g) => selfOk(g) && trigConds.every((cc) => checkCond(cc, g)) : (g) => selfOk(g);
      const spec = {
        ...(range ? { range } : {}),
        ...(e.speed ? { speed: e.speed } : {}),
        description: desc,
        ...(limit ? { limit } : {}),
        ...(trigConds.length ? { condition: fullCond } : {}),
        ...(e.costs?.length ? { cost: async (g) => { for (const cost of e.costs) if ((await payCost(g, cost)) === false) return false; return true; } } : {}),
        ...(e.target ? { target: async (g) => { const pool = candidates(e.target, g).filter((h) => !g.host.hasProp(h.raw, 'cannot_be_targeted')); const picked = await pick(g, { ...e.target, n: { min: Math.min(e.target.n?.min ?? 1, pool.length), max: Math.min(e.target.n?.max ?? 1, pool.length) } }, 'Choose target(s)'); if (!picked.length) return false; g.setTargets(picked); if (!g.card?.isMonster()) g.setFlag(g.card, 'equip', picked[0].uid); return true; } } : {}),
        operation: async (g) => { for (const op of e.ops || []) await runOp(g, op); },
      };
      if (e.kind === 'trigger') c.trigger({ ...spec, event: e.event?.length === 1 ? e.event[0] : e.event, ...(e.mandatory ? { mandatory: true } : {}) });
      else if (e.kind === 'quick') c.quick(spec);
      else if (e.kind === 'ignition') c.ignition(spec);
      else c.activate(spec);
    }
    // Equip Spells follow the equipped monster: when it leaves the field, the Spell is destroyed
    if (equip) {
      c.trigger({ event: 'left_field', range: ['spell'], mandatory: true, description: 'When the equipped monster leaves the field, destroy this card.',
        condition: (g) => { const uid = g.flag(g.card, 'equip'); return !!uid && g.eventCard && g.eventCard.uid === uid; },
        operation: (g) => { g.destroy([g.card]); } });
    }
  }, { name: ir.name, compiled: null, ir: true });
}

/** "for each X" multiplier of a continuous stat bonus. */
function countPer(per, g) {
  const spec = per.spec || (per.text ? { t: 'cards', who: 'both', where: 'grave', filter: { kind: 'any' } } : null);
  return spec ? candidates(spec, g).length : 1;
}

/** Registers every IR card that has no hand-written script yet. */
export function registerIR(irBundle, registry) {
  let n = 0;
  for (const [id, ir] of Object.entries(irBundle.cards || {})) {
    const key = Number(id);
    if (registry.has(key)) continue;
    if (!ir.effects?.length) continue;
    registry.set(key, defineFromIR({ id: key, name: ir.name, effects: ir.effects }));
    n++;
  }
  return n;
}

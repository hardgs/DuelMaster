// ScriptHost: runs card effects for ONE duel.
//   - event queue + trigger collection ("when/if X happens")
//   - chain building, response windows, LIFO resolution
//   - once-per-turn limits, costs, targets
//   - continuous effects (stat modifiers / rule flags) and temporary modifiers
//   - prompts to players (select cards, yes/no, options, chain responses)
import { CardLocation, Phase } from '../../websocket/protobuf.js';
import { getScript } from './registry.js';
import { compile } from './builder.js';
import { GameApi, CardHandle, LOC } from './api.js';

const EVENT_ALIASES = {
  summoned: ['normal_summoned', 'special_summoned', 'flip_summoned', 'fusion_summoned', 'synchro_summoned', 'xyz_summoned', 'link_summoned', 'ritual_summoned', 'pendulum_summoned', 'tribute_summoned'],
  moved_to_hand: ['added_to_hand', 'returned_to_hand', 'drawn'],
};
const MAX_FLUSH_DEPTH = 25;

export class ScriptHost {
  constructor(duel) {
    this.duel = duel;
    this.queue = [];
    this.chain = [];
    this.usage = new Map();
    this.handles = new WeakMap();
    this.depth = 0;
    this._statDepth = 0;
    this.promptSeq = 0;
  }

  // ------------------------------------------------------------ basics
  handle(raw) {
    let h = this.handles.get(raw);
    if (!h) { h = new CardHandle(this, raw); this.handles.set(raw, h); }
    return h;
  }
  makeG(ctx) { return new GameApi(this, ctx); }

  /** Events reach scripts with every card turned into a handle. */
  wrapEvent(ev) {
    const isCard = (x) => x && typeof x === 'object' && x.instanceId !== undefined && x.cardId !== undefined;
    const out = {};
    for (const [k, v] of Object.entries(ev)) {
      if (Array.isArray(v)) out[k] = v.map((x) => (isCard(x) ? this.handle(x) : x));
      else out[k] = isCard(v) ? this.handle(v) : v;
    }
    return out;
  }

  wrapLink(link) {
    return { card: this.handle(link.card), player: link.player, effect: link.effect, get negated() { return link.negated; }, raw: link };
  }

  /** True when some face-up card has a continuous effect with this prop and no target filter (e.g. Jinzo: 'negate_traps') */
  hasGlobalProp(prop) {
    for (const { effect } of this.continuousEffects()) if (effect.props?.includes(prop) && !effect.appliesTo) return true;
    return false;
  }
  effectsOf(raw) {
    const def = getScript(raw.cardId);
    if (!def) return [];
    try { return compile(def); } catch (err) { this.reportError(raw, err, 'compile'); return []; }
  }
  hasScript(raw) { return !!getScript(raw.cardId); }
  controller(raw) { return raw.controller ?? raw.owner; }
  reportError(raw, err, where) {
    console.error(`[script] card ${raw.cardId} (${raw.name}) ${where}:`, err);
    this.duel.logAction('Script', 'error', `${raw.name}: ${where} failed (${err.message})`);
  }

  *allCards() {
    for (const st of [this.duel.player1, this.duel.player2]) {
      yield* this.duel.cardsIn(st, ['hand', 'monster', 'spell', 'field', 'grave', 'banished', 'deck', 'extra']);
    }
  }

  inRange(effect, raw) {
    const loc = LOC[raw.location];
    for (const r of effect.range) {
      if (r === 'set') { if ((loc === 'spell' || loc === 'field') && !raw.faceUp) return true; continue; }
      if ((r === 'monster' || r === 'spell' || r === 'field') && r === loc && raw.faceUp) return true;
      if (r === loc && !['monster', 'spell', 'field'].includes(r)) return true;
    }
    return false;
  }

  // ------------------------------------------------------------ limits
  _limitKey(effect, raw, player) {
    // a shared group ("You can only use 1 of these effects per turn") counts for all effects of the card together
    if (effect.limit.group) return `n${effect.cardId}:g:${effect.limit.group}:${player}`;
    return effect.limit.scope === 'card' ? `c${raw.instanceId}:${effect.id}` : `n${effect.cardId}:${effect.id}:${player}`;
  }
  _period(effect) { return effect.limit.per === 'duel' ? 'duel' : this.duel.turnNumber; }
  limitOk(effect, raw, player) {
    if (!effect.limit) return true;
    const entry = this.usage.get(this._limitKey(effect, raw, player));
    return !(entry && entry.period === this._period(effect) && entry.n >= effect.limit.count);
  }
  markUsed(effect, raw, player, delta = 1) {
    if (!effect.limit) return;
    const key = this._limitKey(effect, raw, player);
    const period = this._period(effect);
    const cur = this.usage.get(key);
    const n = cur && cur.period === period ? cur.n + delta : Math.max(0, delta);
    this.usage.set(key, { period, n });
  }

  // ------------------------------------------------------------ events
  emit(name, data = {}) {
    this.queue.push({ name, turn: this.duel.turnNumber, ...data });
  }

  eventMatches(effect, ev) {
    const wanted = [].concat(effect.event);
    return wanted.some((w) => w === ev.name || (EVENT_ALIASES[w] || []).includes(ev.name));
  }

  safeCondition(effect, raw, player, ev, chainLink) {
    if (!effect.condition) return true;
    try {
      return !!effect.condition(this.makeG({ player, card: raw, effect, event: ev, chainLink }));
    } catch (err) {
      this.reportError(raw, err, `condition of ${effect.id}`);
      return false;
    }
  }

  /** Can this effect be started right now by `player`? (does not check costs, only timing/limits/condition) */
  canActivate(effect, raw, player, { event = null, chainLink = null } = {}) {
    const d = this.duel;
    if (!this.inRange(effect, raw)) return false;
    if (this.controller(raw) !== player) return false;
    if (!this.limitOk(effect, raw, player)) return false;

    if (raw.isTrap && this.hasGlobalProp('negate_traps')) return false; // Jinzo
    if ((raw.mods || []).some((m) => m.prop === 'negated_effects' || m.prop === 'cannot_activate')) return false; // Breakthrough Skill / Fiendish Chain, "cannot activate" locks
    // continuous "players cannot activate X" rules (e.g. "Your opponent cannot activate Spell Cards")
    if (this.hasGlobalProp('lock_all')) return false;
    if (raw.isSpell && this.hasGlobalProp('lock_spell')) return false;
    if (raw.isTrap && this.hasGlobalProp('lock_trap')) return false;
    if (raw.isMonster && this.hasGlobalProp('lock_monster')) return false;

    const topSpeed = this.chain.length ? this.chain[this.chain.length - 1].effect.speed : 0;
    if (effect.speed < topSpeed || (this.chain.length && effect.speed < 2)) return false;

    if (raw.isTrap || (effect.range.includes('set') && !raw.isMonster)) {
      // Set Traps / Quick-Play Spells can't be used the turn they were Set
      if (!raw.faceUp && raw.setTurn === d.turnNumber) return false;
    }
    const ownMain = d.currentTurn === player && (d.currentPhase === Phase.MAIN_1 || d.currentPhase === Phase.MAIN_2);
    if (effect.kind === 'ignition' && !(ownMain && !this.chain.length)) return false;
    if (effect.kind === 'activate' && !event) {
      const quickPlay = raw.isQuickPlay || raw.isTrap || effect.speed >= 2;
      if (!quickPlay && !(ownMain && !this.chain.length)) return false;
      if (quickPlay && raw.location === CardLocation.HAND && d.currentTurn !== player) return false; // hand quick-play: own turn
      if (raw.isSpell && !quickPlay && raw.location === CardLocation.HAND) {
        const needsZone = !raw.isField;
        if (needsZone && !d.getPlayerState(player).field.spellTrapZones.some((z) => !z)) return false;
      }
    }
    return this.safeCondition(effect, raw, player, event, chainLink);
  }

  // ------------------------------------------------------------ prompts
  async ask(player, req) {
    const d = this.duel;
    const r = { ...req, id: ++this.promptSeq, player };
    if (player === 'ai' || !d.promptFn) return this.autoAnswer(r);
    d.waiting = { player, text: req.message || '' };
    d.notify?.();
    try {
      return await d.promptFn(player, r);
    } finally {
      d.waiting = null;
    }
  }

  autoAnswer(r) {
    const d = this.duel;
    switch (r.type) {
      case 'select_card': {
        const mine = (c) => c.controller === r.player;
        const sorted = [...r.cards].sort((a, b) => (mine(a) ? a.atk - b.atk : b.atk - a.atk));
        return { cards: sorted.slice(0, r.min).map((c) => c.uid) };
      }
      case 'yes_no': return { yes: true };
      case 'select_effect': return { index: 0 };
      case 'select_position': return { defense: false };
      case 'chain': return { yes: false };
      default: return {};
    }
  }

  // ------------------------------------------------------------ activation procedure
  /** Pays cost + chooses targets. Returns a chain link, or null if the activation was cancelled. */
  async startActivation(effect, raw, player, { event = null, chainLink = null } = {}) {
    const link = { effect, card: raw, player, targets: [], event, negated: false, chainLink };
    const g = this.makeG({ player, card: raw, effect, event, link, chainLink });
    const wasFaceDown = !raw.faceUp;
    if (wasFaceDown && (raw.location === CardLocation.SPELL_TRAP_ZONE || raw.location === CardLocation.FIELD_ZONE)) raw.faceUp = true;

    this.markUsed(effect, raw, player);
    try {
      if (effect.cost && (await effect.cost(g)) === false) throw new Error('cancelled');
      if (effect.target && (await effect.target(g)) === false) throw new Error('cancelled');
    } catch (err) {
      this.markUsed(effect, raw, player, -1);
      if (wasFaceDown) raw.faceUp = false;
      if (err.message !== 'cancelled') this.reportError(raw, err, `cost/target of ${effect.id}`);
      return null;
    }
    link.targets = g._targets;
    link.targetLocs = new Map(link.targets.map((t) => [t, LOC[t.location]]));
    this.duel.logAction(this.duel.nameOf(player), 'effect', `${raw.name}${effect.description ? ': ' + effect.description : ' activated'}`);
    this.duel.fx('activate', { instanceId: raw.instanceId, cardId: raw.cardId, name: raw.name, text: effect.description || '', playerId: typeof player === 'number' ? player : 0, reason: effect.kind });
    return link;
  }

  /** Effects the player could start with the Activate action on this card (no event). */
  activatableEffects(raw, player) {
    return this.effectsOf(raw).filter((e) => ['activate', 'ignition', 'quick'].includes(e.kind) && !e.event && this.canActivate(e, raw, player));
  }

  /** Called by the engine for the ACTIVATE action. Returns { success, error?, details? }. */
  async playerActivate(raw, player, effectIndex = null) {
    const effects = this.effectsOf(raw).filter((e) => ['activate', 'ignition', 'quick'].includes(e.kind) && !e.event);
    if (!effects.length) {
      return { success: false, error: this.hasScript(raw) ? 'This card has no activatable effect' : `${raw.name} has no script yet (see docs/SCRIPTING.md)` };
    }
    const usable = effects.filter((e) => this.canActivate(e, raw, player));
    let effect;
    if (!usable.length) return { success: false, error: 'Conditions for this effect are not met right now' };
    if (usable.length === 1 || effectIndex === null || !usable.some((e) => e.index === effectIndex)) {
      effect = usable.length === 1 ? usable[0] : usable[await this._pickEffect(player, raw, usable)];
    } else effect = usable.find((e) => e.index === effectIndex);

    const d = this.duel;
    const fromHand = raw.location === CardLocation.HAND;
    const wasSet = (raw.location === CardLocation.SPELL_TRAP_ZONE || raw.location === CardLocation.FIELD_ZONE) && !raw.faceUp;
    if (fromHand && (raw.isSpell || raw.isTrap)) {
      if (!d.placeForActivation(raw)) return { success: false, error: 'No available Spell/Trap Zone' };
    }
    const link = await this.startActivation(effect, raw, player);
    if (!link) {
      if (fromHand && (raw.isSpell || raw.isTrap)) d.moveCard(raw, 'hand', { silent: true });
      if (wasSet) raw.faceUp = false;
      return { success: false, error: 'Activation cancelled' };
    }
    await this.chainWindow([link]);
    return { success: true, details: `Activated ${raw.name}` };
  }

  async _pickEffect(player, raw, effects) {
    const res = await this.ask(player, {
      type: 'select_effect', message: `Choose an effect of ${raw.name}`, source: raw,
      options: effects.map((e, i) => ({ index: i, description: e.description || e.id, canActivate: true })),
    });
    return Math.max(0, Math.min(effects.length - 1, res.index ?? 0));
  }

  // ------------------------------------------------------------ flush: triggers
  /** Resolves everything that was triggered by the events queued so far. */
  async flush() {
    if (this.flushing) return; // re-entrancy: operations that queue events are handled by the loop below
    this.flushing = true;
    try {
      let guard = 0;
      while (this.queue.length && guard++ < MAX_FLUSH_DEPTH && !this.duel.ended) {
        const events = this.queue.splice(0);
        const triggers = this.collectTriggers(events);
        if (!triggers.length) continue;
        const links = [];
        for (const t of triggers) {
          if (!t.effect.mandatory && !(await this.confirmTrigger(t))) continue;
          if (!this.canActivate(t.effect, t.card, t.player, { event: t.event })) continue;
          const link = await this.startActivation(t.effect, t.card, t.player, { event: t.event });
          if (link) links.push(link);
        }
        if (links.length) await this.chainWindow(links);
      }
      if (guard >= MAX_FLUSH_DEPTH) console.warn('[script] trigger loop aborted (too deep)');
      this.queue.length = 0;
    } finally {
      this.flushing = false;
    }
  }

  collectTriggers(events) {
    const found = [];
    for (const ev of events) {
      for (const raw of this.allCards()) {
        for (const effect of this.effectsOf(raw)) {
          if (effect.kind !== 'trigger' || !this.eventMatches(effect, ev)) continue;
          if (!this.inRange(effect, raw)) continue;
          const player = this.controller(raw);
          if (!this.canActivate(effect, raw, player, { event: ev })) continue;
          found.push({ effect, card: raw, player, event: ev });
        }
      }
    }
    // turn player's triggers go on the chain first (SEGOC), then the opponent's
    const tp = this.duel.currentTurn;
    return found.sort((a, b) => (a.player === tp ? 0 : 1) - (b.player === tp ? 0 : 1));
  }

  async confirmTrigger(t) {
    if (t.player === 'ai') return true;
    const res = await this.ask(t.player, {
      type: 'yes_no', source: t.card,
      message: `Activate ${t.card.name}${t.effect.description ? ` — ${t.effect.description}` : ''}?`,
    });
    return !!res.yes;
  }

  // ------------------------------------------------------------ chain
  legalResponses(player, chainLink) {
    const out = [];
    for (const raw of this.allCards()) {
      if (this.controller(raw) !== player) continue;
      for (const effect of this.effectsOf(raw)) {
        if (!['activate', 'quick'].includes(effect.kind) || effect.event) continue;
        if (this.canActivate(effect, raw, player, { chainLink })) out.push({ effect, card: raw });
      }
    }
    return out;
  }

  async chainWindow(links) {
    this.chain.push(...links);
    this.duel.notify?.();
    let priority = this.duel.opponentOf(this.chain[this.chain.length - 1].player);
    let passes = 0;
    let guard = 0;
    while (passes < 2 && guard++ < 40 && !this.duel.ended) {
      const top = this.chain[this.chain.length - 1];
      const responses = this.legalResponses(priority, top);
      let link = null;
      if (responses.length && priority !== 'ai') {
        const res = await this.ask(priority, {
          type: 'chain', source: top.card,
          message: `${top.card.name} is on the chain. Respond?`,
          chainOptions: responses.map((r, i) => ({ uid: r.card.instanceId, effectIndex: i, description: `${r.card.name}${r.effect.description ? ' — ' + r.effect.description : ''}` })),
        });
        if (res.yes && responses[res.index ?? 0]) {
          const r = responses[res.index ?? 0];
          link = await this.startActivation(r.effect, r.card, priority, { chainLink: top });
        }
      }
      if (link) { this.chain.push(link); this.duel.notify?.(); passes = 0; }
      else passes++;
      priority = this.duel.opponentOf(priority);
    }
    await this.resolveChain();
  }

  async resolveChain() {
    while (this.chain.length && !this.duel.ended) {
      const link = this.chain[this.chain.length - 1];
      await this.resolveLink(link);
      this.chain.pop();
      this.duel.notify?.();
    }
    this.chain.length = 0;
  }

  stillValid(raw, link) {
    // targets must still be where they were chosen
    return !!raw && (raw.location !== CardLocation.DECK || link?.effect?.range?.includes('deck'));
  }

  async resolveLink(link) {
    const { effect, card } = link;
    if (link.negated) { this.finishSpell(link); return; }
    if (effect.operation) {
      const valid = link.targets.filter((t) => this._targetStillThere(t, link));
      const g = this.makeG({ player: link.player, card, effect, event: link.event, link, targets: valid, chainLink: link.chainLink });
      if (link.targets.length && !valid.length && effect.target) {
        this.duel.logAction(this.duel.nameOf(link.player), 'effect', `${card.name}: target is gone, effect fizzled`);
      } else {
        try { await effect.operation(g); } catch (err) { this.reportError(card, err, `operation of ${effect.id}`); }
      }
    }
    this.finishSpell(link);
  }

  _targetStillThere(t, link) {
    const origin = link.targetLocs?.get?.(t);
    return !origin || LOC[t.location] === origin;
  }

  // Normal/Quick-Play Spells and Normal Traps go to the Graveyard after resolving
  finishSpell(link) {
    const raw = link.card;
    if (!(raw.isSpell || raw.isTrap) || raw.isContinuous || raw.isField || raw.race === 'Equip') return;
    if (!['activate', 'trigger', 'quick'].includes(link.effect.kind) || link.effect.stays) return;
    if (raw.location === CardLocation.SPELL_TRAP_ZONE || raw.location === CardLocation.FIELD_ZONE) {
      this.duel.moveCard(raw, 'grave', { reason: 'rule' });
    }
  }

  chainSummary() {
    return this.chain.map((l) => ({
      cardId: l.card.cardId, instanceId: l.card.instanceId, name: l.card.name,
      playerId: typeof l.player === 'number' ? l.player : 0,
      description: l.effect.description || '', negated: !!l.negated,
    }));
  }

  // ------------------------------------------------------------ stats / continuous effects / modifiers
  addMod(raw, mod) { raw.mods = [...(raw.mods || []), mod]; }

  clearMods(until) { for (const raw of this.allCards()) if (raw.mods?.length) raw.mods = raw.mods.filter((m) => m.until !== until); }
  onPhaseChange() { this.clearMods('end_phase'); }
  onTurnEnd() { this.clearMods('end_turn'); this.clearMods('end_phase'); }

  *continuousEffects() {
    for (const raw of this.allCards()) {
      if (raw.location !== CardLocation.MONSTER_ZONE && raw.location !== CardLocation.SPELL_TRAP_ZONE && raw.location !== CardLocation.FIELD_ZONE) continue;
      if ((raw.mods || []).some((m) => m.prop === 'negated_effects')) continue; // Breakthrough Skill / Fiendish Chain etc.
      for (const effect of this.effectsOf(raw)) {
        if (effect.kind === 'continuous' && this.inRange(effect, raw)) yield { effect, raw };
      }
    }
  }

  level(raw) {
    let value = raw.level || 0;
    for (const m of raw.mods || []) if (m.setLevel !== undefined) value = m.setLevel;
    for (const m of raw.mods || []) value += m.level || 0;
    return Math.max(0, value);
  }

  stat(raw, key) {
    let value = raw[key] || 0;
    if (!raw.isMonster) return value;
    for (const m of raw.mods || []) {
      const set = key === 'atk' ? m.setAtk : m.setDef;
      if (set !== undefined) value = set;
    }
    for (const m of raw.mods || []) value += (key === 'atk' ? m.atk : m.def) || 0;
    if (this._statDepth > 3) return value;
    this._statDepth++;
    try {
      const target = this.handle(raw);
      for (const { effect, raw: src } of this.continuousEffects()) {
        if (!effect.stat || effect.stat[key] === undefined) continue;
        const g = this.makeG({ player: this.controller(src), card: src, effect });
        let applies = effect.appliesTo ? effect.appliesTo(g, target) : src === raw;
        if (!applies) continue;
        const v = effect.stat[key];
        value += typeof v === 'function' ? v(g, target) : v;
      }
    } catch (err) {
      console.error('[script] continuous stat error:', err);
    } finally {
      this._statDepth--;
    }
    return Math.max(0, value);
  }

  hasProp(raw, prop) {
    if ((raw.mods || []).some((m) => m.prop === prop)) return true;
    if (this._statDepth > 3) return false;
    this._statDepth++;
    try {
      const target = this.handle(raw);
      for (const { effect, raw: src } of this.continuousEffects()) {
        if (!effect.props || !effect.props.includes(prop)) continue;
        const g = this.makeG({ player: this.controller(src), card: src, effect });
        if (effect.appliesTo ? effect.appliesTo(g, target) : src === raw) return true;
      }
    } catch (err) {
      console.error('[script] continuous prop error:', err);
    } finally {
      this._statDepth--;
    }
    return false;
  }
}

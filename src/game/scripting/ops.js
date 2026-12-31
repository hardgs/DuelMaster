// Engine operations used by the scripting layer (and now by the rules code too).
// Installed onto DuelEngine.prototype, so every card movement - from a script OR from the
// summon/battle rules - goes through moveCard() and emits the events triggers listen to.
import { CardLocation, Phase } from '../../websocket/protobuf.js';
import { LOC } from './api.js';

const DEST = {
  hand: CardLocation.HAND, grave: CardLocation.GRAVEYARD, banished: CardLocation.BANISHED,
  deck: CardLocation.DECK, extra: CardLocation.EXTRA_DECK,
};

export const ops = {
  nameOf(player) { return player === this.player2Id ? this.player2Name : this.player1Name; },
  opponentOf(player) { return player === this.player1Id ? this.player2Id : this.player1Id; },
  stateOf(card) { return card.owner === this.player2Id ? this.player2 : this.player1; },

  atk(card) { return this.script.stat(card, 'atk'); },
  def(card) { return this.script.stat(card, 'def'); },

  /** All card objects of a player in the given locations ('hand','monster','spell','field','grave','banished','deck','extra') */
  cardsIn(st, locs) {
    const out = [];
    for (const l of locs) {
      switch (l) {
        case 'hand': out.push(...st.hand); break;
        case 'monster': out.push(...st.field.monsterZones.filter(Boolean), ...st.field.extraMonsterZones.filter(Boolean)); break;
        case 'spell': out.push(...st.field.spellTrapZones.filter(Boolean)); break;
        case 'field': if (st.field.fieldZone) out.push(st.field.fieldZone); break;
        case 'grave': out.push(...st.graveyard); break;
        case 'banished': out.push(...st.banished); break;
        case 'deck': out.push(...st.deck); break;
        case 'extra': out.push(...st.extraDeck); break;
        default: break;
      }
    }
    return out;
  },

  /** Removes the card from whichever zone currently holds it. */
  detach(card) {
    for (const st of [this.player1, this.player2]) {
      st.hand = st.hand.filter((c) => c !== card);
      st.deck = st.deck.filter((c) => c !== card);
      st.graveyard = st.graveyard.filter((c) => c !== card);
      st.banished = st.banished.filter((c) => c !== card);
      st.extraDeck = st.extraDeck.filter((c) => c !== card);
      for (const zones of [st.field.monsterZones, st.field.spellTrapZones, st.field.extraMonsterZones]) {
        zones.forEach((c, i) => { if (c === card) zones[i] = null; });
      }
      if (st.field.fieldZone === card) st.field.fieldZone = null;
    }
  },

  /**
   * The ONE way cards change zone. opts: { reason, by, faceDown, position: 'top'|'bottom'|'shuffle', destroy, silent }
   * Returns true when the card moved.
   */
  moveCard(card, dest, opts = {}) {
    const from = LOC[card.location] || 'deck';
    const wasOnField = ['monster', 'spell', 'field'].includes(from);
    const st = this.stateOf(card);
    this.detach(card);

    switch (dest) {
      case 'grave': st.graveyard.push(card); card.faceUp = true; break;
      case 'banished': st.banished.push(card); card.faceUp = !opts.faceDown; break;
      case 'hand': st.hand.push(card); card.faceUp = true; break;
      case 'deck':
        if (opts.position === 'bottom') st.deck.unshift(card); else st.deck.push(card);
        card.faceUp = false;
        break;
      case 'extra': st.extraDeck.push(card); card.faceUp = false; break;
      default: throw new Error(`moveCard: bad destination ${dest}`);
    }
    card.location = DEST[dest];
    card.locationIndex = -1;
    card.inDefense = false;
    if (wasOnField) { card.mods = []; card.summonedTurn = undefined; }
    if (dest === 'hand' && !opts.silent && st.hand.length > 99) st.hand.length = 99;

    // visual event for the duel animation layer (hidden while it moves between hidden zones)
    const pid = typeof card.owner === 'number' ? card.owner : 0;
    const secret = (from === 'hand' || from === 'deck' || from === 'extra') && (dest === 'hand' || dest === 'deck' || dest === 'extra');
    this.fx('move', { instanceId: card.instanceId, cardId: card.cardId, name: card.name, playerId: pid, from, to: dest, reason: opts.reason || 'rule', text: opts.destroy ? 'destroy' : '', hidden: secret });

    if (!opts.silent) {
      const data = { cards: [card], card, from, reason: opts.reason || 'rule', by: opts.by, player: card.owner };
      if (wasOnField) this.script.emit('left_field', data);
      if (dest === 'grave') this.script.emit('sent_to_grave', data);
      if (opts.destroy) this.script.emit('destroyed', data);
      if (dest === 'banished') this.script.emit('banished', data);
      if (dest === 'hand') {
        this.script.emit('added_to_hand', data);
        if (wasOnField) this.script.emit('returned_to_hand', data);
      }
      if (dest === 'deck') this.script.emit('returned_to_deck', data);
    }
    return true;
  },

  /** Destroy: respects indestructible props. Returns false when the card survived. */
  destroyCard(card, { reason = 'effect', by } = {}) {
    const prop = reason === 'battle' ? 'indestructible_battle' : 'indestructible_effect';
    if (this.script.hasProp(card, prop)) {
      this.logAction(this.nameOf(card.owner), 'effect', `${card.name} cannot be destroyed`);
      return false;
    }
    return this.moveCard(card, 'grave', { reason, by, destroy: true });
  },

  drawCards(st, n = 1, { reason = 'rule' } = {}) {
    const drawn = [];
    for (let i = 0; i < n && st.deck.length; i++) {
      const card = st.deck.pop();
      card.location = CardLocation.HAND;
      card.faceUp = true;
      st.hand.push(card);
      drawn.push(card);
    }
    if (drawn.length) this.script.emit('drawn', { cards: drawn, card: drawn[0], player: st.userId, reason });
    for (const c of drawn) this.fx('draw', { instanceId: c.instanceId, cardId: c.cardId, name: c.name, playerId: typeof st.userId === 'number' ? st.userId : 0, hidden: true });
    return drawn;
  },

  changeLP(player, delta, { reason = 'effect', by } = {}) {
    const st = this.getPlayerState(player);
    if (!st) return 0;
    if (delta < 0 && reason === 'battle' && this.noBattleDamage?.[player] === this.turnNumber) return 0;
    const before = st.lp;
    st.lp = Math.max(0, st.lp + delta);
    const applied = st.lp - before;
    if (applied !== 0) {
      this.script.emit('lp_changed', { player, amount: applied, reason, by });
      this.script.emit(applied < 0 ? 'damage_dealt' : 'recovered', { player, amount: Math.abs(applied), reason, by });
      this.fx('lp', { playerId: typeof player === 'number' ? player : 0, amount: applied, reason, targetId: player === 'ai' ? 1 : 0 });
    }
    this.checkWinCondition();
    return applied;
  },

  specialSummonCard(card, player, { position = 'attack', faceUp = true, by, summonType = 'special' } = {}) {
    const st = this.getPlayerState(player);
    if (!st) return false;
    const idx = st.field.monsterZones.findIndex((z) => z === null);
    if (idx === -1) return false;
    const from = LOC[card.location];
    this.detach(card);
    card.location = CardLocation.MONSTER_ZONE;
    card.locationIndex = idx;
    card.faceUp = faceUp;
    card.inDefense = faceUp ? position === 'defense' : true;
    card.summonedTurn = this.turnNumber;
    card.controller = player;
    st.field.monsterZones[idx] = card;
    this.emitSummonEvent(card, player, summonType, from, by);
    return true;
  },

  emitSummonEvent(card, player, summonType, from, by) {
    const data = { cards: [card], card, from, player, by, summonType: summonType || 'special' };
    const specific = { fusion: 'fusion_summoned', synchro: 'synchro_summoned', xyz: 'xyz_summoned', link: 'link_summoned', ritual: 'ritual_summoned', pendulum: 'pendulum_summoned', tribute: 'tribute_summoned', normal: 'normal_summoned', flip: 'flip_summoned' };
    if (summonType === 'normal') this.script.emit('normal_summoned', data);
    else if (summonType === 'flip') this.script.emit('flip_summoned', data);
    else this.script.emit('special_summoned', data);
    if (specific[summonType] && summonType !== 'normal') this.script.emit(specific[summonType], data);
    if (summonType === 'tribute') this.script.emit('normal_summoned', data);
    this.fx('summon', { instanceId: card.instanceId, cardId: card.cardId, name: card.name, playerId: typeof player === 'number' ? player : 0, text: summonType || 'special' });
  },

  findMaterialRaw(id) {
    this.materialRefs = this.materialRefs || {};
    return this.materialRefs[id] || null;
  },

  /** Script: Tribute Summon a monster from the hand. */
  scriptTributeSummon(player, card, tributes = []) {
    const st = this.getPlayerState(player);
    if (!st || !card || !card.isMonster) return false;
    const mats = [...new Set(tributes)].filter((m) => m && m.isMonster && m !== card);
    const zones = st.field.monsterZones;
    const freeAfter = (i) => zones[i] === null || mats.includes(zones[i]);
    let idx = zones.findIndex((_, i) => freeAfter(i));
    if (idx === -1) return false;
    for (const m of mats) this.moveCard(m, 'grave', { reason: 'tribute', by: player });
    this.moveCard(card, 'hand', { silent: true });
    this.detach(card);
    card.location = CardLocation.MONSTER_ZONE;
    card.locationIndex = idx;
    card.faceUp = true;
    card.inDefense = false;
    card.controller = player;
    card.summonedTurn = this.turnNumber;
    zones[idx] = card;
    st.hasNormalSummoned = true;
    this.emitSummonEvent(card, player, mats.length ? 'tribute' : 'normal', 'hand', player);
    return true;
  },

  scriptNormalSummon(player, card) {
    return this.scriptTributeSummon(player, card, []);
  },

  /** Script: Special Summon a Token. */
  scriptToken(player, spec = {}) {
    const st = this.getPlayerState(player);
    if (!st) return null;
    let idx = st.field.monsterZones.findIndex((z) => z === null);
    let extra = false;
    if (idx === -1) { idx = st.field.extraMonsterZones.findIndex((z) => z === null); extra = true; }
    if (idx === -1) return null;
    const raw = {
      instanceId: this.nextInstanceId++, cardId: 0, owner: player, name: spec.name || 'Token',
      type: spec.type || 'Token', frameType: 'token', desc: '', race: spec.race || 'Warrior',
      attribute: spec.attribute || 'EARTH', level: spec.level || 1, atk: spec.atk || 0, def: spec.def || 0,
      isMonster: true, isSpell: false, isTrap: false, isNormal: !spec.effect, isEffect: !!spec.effect,
      isRitual: false, isFusion: false, isSynchro: false, isXyz: false, isLink: false, isPendulum: false,
      isTuner: !!spec.tuner, isToken: true, isContinuous: false, isField: false, isQuickPlay: false,
      faceUp: true, inDefense: spec.position === 'defense', location: extra ? CardLocation.EXTRA_MONSTER_ZONE : CardLocation.MONSTER_ZONE,
      locationIndex: idx, controller: player, summonedTurn: this.turnNumber, materials: [], overlayCount: 0, counters: [],
    };
    if (extra) st.field.extraMonsterZones[idx] = raw; else st.field.monsterZones[idx] = raw;
    this.emitSummonEvent(raw, player, 'token', 'token', player);
    return raw;
  },

  /** Script: Fusion / Synchro / Xyz / Link / Ritual Summon using given materials. */
  scriptExtraSummon(player, target, materials = [], kind = 'fusion', opts = {}) {
    const st = this.getPlayerState(player);
    if (!st || !target || !target.isMonster) return false;
    let idx = -1, extraZone = false;
    if (kind === 'link') {
      idx = st.field.extraMonsterZones.findIndex((z) => z === null);
      if (idx !== -1) extraZone = true;
      else idx = st.field.monsterZones.findIndex((z) => z === null);
    } else {
      idx = st.field.monsterZones.findIndex((z) => z === null);
    }
    if (idx === -1) return false;
    const mats = [...new Set(materials)].filter((m) => m && m !== target);
    for (const m of mats) {
      if (kind === 'xyz') {
        this.materialRefs = this.materialRefs || {};
        this.materialRefs[m.instanceId] = m;
        this.detach(m);
        target.materials = target.materials || [];
        target.materials.push(m.instanceId);
        target.overlayCount = (target.overlayCount || 0) + 1;
      } else {
        this.moveCard(m, 'grave', { reason: kind === 'ritual' ? 'tribute' : 'material', by: player });
      }
    }
    const from = LOC[target.location] || 'extra';
    this.detach(target);
    target.location = extraZone ? CardLocation.EXTRA_MONSTER_ZONE : CardLocation.MONSTER_ZONE;
    target.locationIndex = idx;
    target.faceUp = true;
    target.inDefense = opts.position === 'defense';
    target.controller = player;
    target.summonedTurn = this.turnNumber;
    if (extraZone) st.field.extraMonsterZones[idx] = target; else st.field.monsterZones[idx] = target;
    this.emitSummonEvent(target, player, kind, from, player);
    return true;
  },

  scriptPendulumSummon(player, cards = [], opts = {}) {
    const st = this.getPlayerState(player);
    if (!st) return 0;
    const left = st.field.spellTrapZones[0];
    const right = st.field.spellTrapZones[4];
    if (!left || !right || !left.isPendulum || !right.isPendulum) return 0;
    const low = Math.min(left.pendulumScale || 0, right.pendulumScale || 0);
    const high = Math.max(left.pendulumScale || 0, right.pendulumScale || 0);
    let pool = [...new Set(cards)].filter((c) => c && c.isPendulum && c.isMonster && (c.location === CardLocation.HAND || c.location === CardLocation.EXTRA_DECK));
    if (!pool.length) pool = [...st.hand, ...st.extraDeck].filter((c) => c.isPendulum && c.isMonster);
    let n = 0;
    for (const c of pool) {
      if (c.level <= low || c.level >= high) continue;
      const idx = st.field.monsterZones.findIndex((z) => z === null);
      if (idx === -1) break;
      const from = LOC[c.location] || 'hand';
      this.detach(c);
      c.location = CardLocation.MONSTER_ZONE;
      c.locationIndex = idx;
      c.faceUp = true;
      c.inDefense = false;
      c.controller = player;
      c.summonedTurn = this.turnNumber;
      st.field.monsterZones[idx] = c;
      this.emitSummonEvent(c, player, 'pendulum', from, player);
      n++;
    }
    return n;
  },

  scriptSetCard(player, card, opts = {}) {
    const st = this.getPlayerState(player);
    if (!st || !card) return false;
    const from = LOC[card.location] || 'hand';
    const faceUp = opts.faceUp === true;
    if (card.isMonster && opts.zone === 'spell') {
      const spIdx = st.field.spellTrapZones.findIndex((z) => z === null);
      if (spIdx === -1) return false;
      this.detach(card);
      card.location = CardLocation.SPELL_TRAP_ZONE;
      card.locationIndex = spIdx;
      card.faceUp = faceUp;
      card.controller = player;
      card.setTurn = this.turnNumber;
      st.field.spellTrapZones[spIdx] = card;
      this.script.emit('set', { cards: [card], card, player, from });
      return true;
    }
    if (card.isMonster) {
      if (opts.zone === 'pendulum' && card.isPendulum) return this.placeInPendulumZone(card, player);
      const idx = st.field.monsterZones.findIndex((z) => z === null);
      if (idx === -1) return false;
      this.detach(card);
      card.location = CardLocation.MONSTER_ZONE;
      card.locationIndex = idx;
      card.faceUp = faceUp;
      card.inDefense = true;
      card.controller = player;
      card.setTurn = this.turnNumber;
      card.summonedTurn = this.turnNumber;
      st.field.monsterZones[idx] = card;
      this.script.emit('set', { cards: [card], card, player, from });
      return true;
    }
    if (card.isField) {
      if (st.field.fieldZone) this.moveCard(st.field.fieldZone, 'grave', { reason: 'rule' });
      this.detach(card);
      card.location = CardLocation.FIELD_ZONE;
      card.locationIndex = 0;
      card.faceUp = faceUp;
      card.controller = player;
      card.setTurn = this.turnNumber;
      st.field.fieldZone = card;
      st.hasSetThisTurn = true;
      this.script.emit('set', { cards: [card], card, player, from });
      return true;
    }
    if (!card.isSpell && !card.isTrap) return false;
    const idx = st.field.spellTrapZones.findIndex((z) => z === null);
    if (idx === -1) return false;
    this.detach(card);
    card.location = CardLocation.SPELL_TRAP_ZONE;
    card.locationIndex = idx;
    card.faceUp = faceUp;
    card.controller = player;
    card.setTurn = this.turnNumber;
    st.field.spellTrapZones[idx] = card;
    st.hasSetThisTurn = true;
    this.script.emit('set', { cards: [card], card, player, from });
    return true;
  },

  scriptChangeControl(card, toPlayer) {
    if (!card || card.location !== CardLocation.MONSTER_ZONE) return false;
    const fromP = this.stateOf(card);
    const fromState = this.getPlayerState(card.controller ?? card.owner);
    const toState = this.getPlayerState(toPlayer);
    if (!fromState || !toState) return false;
    const oldIdx = fromState.field.monsterZones.indexOf(card);
    if (oldIdx !== -1) fromState.field.monsterZones[oldIdx] = null;
    const idx = toState.field.monsterZones.findIndex((z) => z === null);
    if (idx === -1) { if (oldIdx !== -1) fromState.field.monsterZones[oldIdx] = card; return false; }
    toState.field.monsterZones[idx] = card;
    card.controller = toPlayer;
    card.locationIndex = idx;
    this.script.emit('control_changed', { cards: [card], card, player: toPlayer, from: card.controller });
    return true;
  },

  scriptAttachMaterial(target, cards = []) {
    if (!target) return 0;
    this.materialRefs = this.materialRefs || {};
    let n = 0;
    for (const m of [...new Set(cards)]) {
      if (!m || m === target) continue;
      this.materialRefs[m.instanceId] = m;
      this.detach(m);
      target.materials = target.materials || [];
      target.materials.push(m.instanceId);
      target.overlayCount = (target.overlayCount || 0) + 1;
      n++;
    }
    return n;
  },

  scriptDetachMaterial(card, n = 1) {
    if (!card || !Array.isArray(card.materials)) return 0;
    let moved = 0;
    for (let i = 0; i < n && card.materials.length; i++) {
      const id = card.materials.shift();
      card.overlayCount = Math.max(0, (card.overlayCount || 0) - 1);
      const raw = this.findMaterialRaw(id);
      if (raw) { this.moveCard(raw, 'grave', { reason: 'detach', by: this.currentTurn }); moved++; }
    }
    return moved;
  },

  setCardPosition(card, position) {
    if (card.location !== CardLocation.MONSTER_ZONE) return false;
    if (this.script.hasProp(card, 'cannot_change_position')) return false; // e.g. Shadow Spell / Spellbinding Circle
    if (position === 'facedown') { card.inDefense = true; card.faceUp = false; }
    else { card.inDefense = position === 'defense'; card.faceUp = true; }
    return true;
  },

  flipCard(card, { by } = {}) {
    if (card.faceUp) return false;
    card.faceUp = true;
    this.script.emit('flipped', { cards: [card], card, player: card.owner, by });
    this.fx('flip', { instanceId: card.instanceId, cardId: card.cardId, name: card.name, playerId: typeof card.owner === 'number' ? card.owner : 0 });
    return true;
  },

  /** Moves a Spell/Trap from the hand onto the field so it can be activated. */
  placeForActivation(card) {
    const st = this.stateOf(card);
    this.detach(card);
    if (card.isField) {
      if (st.field.fieldZone) this.moveCard(st.field.fieldZone, 'grave', { reason: 'rule' });
      st.field.fieldZone = card;
      card.location = CardLocation.FIELD_ZONE;
      card.locationIndex = 0;
    } else {
      const i = st.field.spellTrapZones.findIndex((z) => z === null);
      if (i === -1) { st.hand.push(card); card.location = CardLocation.HAND; return false; }
      st.field.spellTrapZones[i] = card;
      card.location = CardLocation.SPELL_TRAP_ZONE;
      card.locationIndex = i;
    }
    card.faceUp = true;
    return true;
  },

  /** Moves a Pendulum Monster from the hand into a free Pendulum Zone (the outer Spell/Trap Zones). */
  placeInPendulumZone(card, player) {
    const st = this.getPlayerState(player);
    if (!st || !card.isPendulum || card.location !== CardLocation.HAND) return false;
    const idx = [0, 4].find((i) => !st.field.spellTrapZones[i]);
    if (idx === undefined) return false;
    this.detach(card);
    st.field.spellTrapZones[idx] = card;
    card.location = CardLocation.SPELL_TRAP_ZONE;
    card.locationIndex = idx;
    card.faceUp = true;
    card.setTurn = this.turnNumber;
    this.fx('set', { instanceId: card.instanceId, cardId: card.cardId, name: card.name, playerId: typeof player === 'number' ? player : 0 });
    return true;
  },

  // ---- legacy primitives (the rules code calls these) now go through moveCard so events fire
  sendToGraveyard(st, card) { this.moveCard(card, 'grave', { reason: this.reasonCtx || 'rule' }); },
  banishCard(st, card, faceDown = false) { this.moveCard(card, 'banished', { faceDown, reason: this.reasonCtx || 'rule' }); },
  removeFromField(st, card) { this.detach(card); }, // older call sites remove, then move
  drawCard(st) { return this.drawCards(st, 1, { reason: 'rule' })[0] || null; },

  // ---- hand size (6) is enforced in the End Phase
  async discardToHandLimit(st, limit = 6) {
    const excess = st.hand.length - limit;
    if (excess <= 0) return;
    let chosen;
    const player = st.userId;
    if (player === 'ai' || !this.promptFn) {
      chosen = [...st.hand].sort((a, b) => this.atk(a) - this.atk(b)).slice(0, excess);
    } else {
      const handles = st.hand.map((c) => this.script.handle(c));
      const res = await this.script.ask(player, { type: 'select_card', message: `Discard ${excess} card(s) (hand limit is ${limit})`, cards: handles, min: excess, max: excess });
      const ids = new Set(res.cards || []);
      chosen = st.hand.filter((c) => ids.has(c.instanceId)).slice(0, excess);
      if (chosen.length < excess) chosen = [...chosen, ...st.hand.filter((c) => !chosen.includes(c))].slice(0, excess);
    }
    for (const c of chosen) this.moveCard(c, 'grave', { reason: 'discard', by: player });
  },
};

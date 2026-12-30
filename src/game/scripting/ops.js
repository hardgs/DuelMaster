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

  specialSummonCard(card, player, { position = 'attack', faceUp = true, by } = {}) {
    const st = this.getPlayerState(player);
    if (!st) return false;
    const idx = st.field.monsterZones.findIndex((z) => z === null);
    if (idx === -1) return false;
    const from = LOC[card.location];
    this.detach(card);
    card.location = CardLocation.MONSTER_ZONE;
    card.locationIndex = idx;
    card.faceUp = faceUp;
    card.inDefense = position === 'defense';
    card.summonedTurn = this.turnNumber;
    card.controller = player;
    st.field.monsterZones[idx] = card;
    this.script.emit('special_summoned', { cards: [card], card, from, player, by });
    this.fx('summon', { instanceId: card.instanceId, cardId: card.cardId, name: card.name, playerId: typeof player === 'number' ? player : 0, text: 'special' });
    return true;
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

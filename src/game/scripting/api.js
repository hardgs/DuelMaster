// The API card scripts talk to: `g` (GameApi) and the card handles it returns.
// Scripts never touch engine internals; everything goes through here.
import { CardLocation, Phase } from '../../websocket/protobuf.js';

export const LOC = {
  [CardLocation.DECK]: 'deck',
  [CardLocation.HAND]: 'hand',
  [CardLocation.MONSTER_ZONE]: 'monster',
  [CardLocation.SPELL_TRAP_ZONE]: 'spell',
  [CardLocation.FIELD_ZONE]: 'field',
  [CardLocation.GRAVEYARD]: 'grave',
  [CardLocation.BANISHED]: 'banished',
  [CardLocation.EXTRA_DECK]: 'extra',
  [CardLocation.EXTRA_MONSTER_ZONE]: 'monster',
};
const PHASE_NAME = { [Phase.DRAW]: 'draw', [Phase.STANDBY]: 'standby', [Phase.MAIN_1]: 'main1', [Phase.BATTLE]: 'battle', [Phase.MAIN_2]: 'main2', [Phase.END]: 'end' };

/** Read-only view of a card in the duel (what scripts see). */
export class CardHandle {
  constructor(host, raw) {
    this.host = host;
    this.raw = raw;
  }
  get uid() { return this.raw.instanceId; }
  get id() { return this.raw.cardId; }
  get code() { return this.raw.cardId; }
  get name() { return this.raw.name; }
  get desc() { return this.raw.desc; }
  get level() { return this.host.level(this.raw); }
  get baseLevel() { return this.raw.level || 0; }
  get rank() { return this.host.level(this.raw); }
  get counters() { return this.raw.counterMap || {}; }
  get isToken() { return !!this.raw.isToken || this.typeIncludes('Token'); }
  counter(kind) { return (this.raw.counterMap || {})[kind] || 0; }
  get race() { return this.raw.race; }
  get attribute() { return this.raw.attribute; }
  get atk() { return this.host.stat(this.raw, 'atk'); }
  get def() { return this.host.stat(this.raw, 'def'); }
  get baseAtk() { return this.raw.atk || 0; }
  get baseDef() { return this.raw.def || 0; }
  get location() { return LOC[this.raw.location] ?? 'deck'; }
  get controller() { return this.raw.controller ?? this.raw.owner; }
  get owner() { return this.raw.owner; }
  get faceUp() { return !!this.raw.faceUp; }
  get faceDown() { return !this.raw.faceUp; }
  get position() { return !this.raw.faceUp ? 'facedown' : this.raw.inDefense ? 'defense' : 'attack'; }
  get onField() { return ['monster', 'spell', 'field'].includes(this.location); }
  get summonedThisTurn() { return this.raw.summonedTurn === this.host.duel.turnNumber; }
  get setThisTurn() { return this.raw.setTurn === this.host.duel.turnNumber; }

  isMonster() { return !!this.raw.isMonster; }
  isSpell() { return !!this.raw.isSpell; }
  isTrap() { return !!this.raw.isTrap; }
  isNormal() { return !!this.raw.isNormal; }
  isEffect() { return !!this.raw.isEffect; }
  isFusion() { return !!this.raw.isFusion; }
  isSynchro() { return !!this.raw.isSynchro; }
  isXyz() { return !!this.raw.isXyz; }
  isLink() { return !!this.raw.isLink; }
  isRitual() { return !!this.raw.isRitual; }
  isTuner() { return !!this.raw.isTuner || this.typeIncludes('Tuner'); }
  isExtraDeckMonster() { return this.isFusion() || this.isSynchro() || this.isXyz() || this.isLink(); }
  isContinuous() { return !!this.raw.isContinuous; }
  isQuickPlay() { return !!this.raw.isQuickPlay; }
  isFieldSpell() { return !!this.raw.isField; }
  /** Spell/Trap subtype by race: 'Normal' | 'Continuous' | 'Quick-Play' | 'Equip' | 'Field' | 'Ritual' | 'Counter' */
  get subtype() { return this.raw.race; }
  /** Type text contains word (e.g. card.typeIncludes('Tuner')) - uses the printed type line. */
  typeIncludes(word) { return String(this.raw.type || '').includes(word) || String(this.raw.humanType || '').includes(word); }
  inAttackPosition() { return this.position === 'attack'; }
  inDefensePosition() { return this.position === 'defense'; }
  toString() { return `${this.name}#${this.uid}`; }
}

export class GameApi {
  /**
   * @param host    ScriptHost
   * @param ctx     { player, card (raw), effect, event, link }
   */
  constructor(host, ctx = {}) {
    this.host = host;
    this.duel = host.duel;
    this._player = ctx.player;
    this._card = ctx.card || null;
    this.effect = ctx.effect || null;
    this.event = ctx.event ? host.wrapEvent(ctx.event) : null; // normalised: cards/card/by/target are handles
    this.link = ctx.link || null; // the chain link being resolved / activated
    this._targets = ctx.targets || [];
    this.chainLink = ctx.chainLink ? host.wrapLink(ctx.chainLink) : null; // link we are responding to: { card (handle), player, effect, negated }
  }

  // ---------------------------------------------------------------- identity
  get player() { return this._player; }
  get opponent() { return this.opponentOf(this._player); }
  get card() { return this._card ? this.host.handle(this._card) : null; }
  get turn() { return this.duel.turnNumber; }
  get turnPlayer() { return this.duel.currentTurn; }
  get isMyTurn() { return this.duel.currentTurn === this._player; }
  get phase() { return PHASE_NAME[this.duel.currentPhase]; }
  get isMainPhase() { return this.phase === 'main1' || this.phase === 'main2'; }
  get isBattlePhase() { return this.phase === 'battle'; }
  opponentOf(player) { return player === this.duel.player1Id ? this.duel.player2Id : this.duel.player1Id; }
  /** Event cards as handles (e.g. the monsters that were summoned). */
  get eventCards() { return this.event?.cards || []; }
  get eventCard() { return this.eventCards[0] || null; }

  // ----------------------------------------------------------------- queries
  _state(p) { return this.duel.getPlayerState(p); }

  /**
   * g.cards({ player: id | 'me' | 'opponent' | 'both', location: 'hand' | ['monster','spell'] , filter, faceUp, kind })
   */
  cards({ player = 'both', location, filter, faceUp, kind } = {}) {
    const who = player === 'me' ? [this._player] : player === 'opponent' ? [this.opponent]
      : player === 'both' ? [this.duel.player1Id, this.duel.player2Id] : [player];
    const locs = location ? [].concat(location) : ['hand', 'monster', 'spell', 'field', 'grave', 'banished'];
    const out = [];
    for (const p of who) {
      const st = this._state(p);
      if (!st) continue;
      for (const raw of this.duel.cardsIn(st, locs)) {
        const h = this.host.handle(raw);
        if (faceUp !== undefined && h.faceUp !== faceUp) continue;
        if (kind === 'monster' && !h.isMonster()) continue;
        if (kind === 'spell' && !h.isSpell()) continue;
        if (kind === 'trap' && !h.isTrap()) continue;
        if (kind === 'spelltrap' && h.isMonster()) continue;
        if (filter && !filter(h)) continue;
        out.push(h);
      }
    }
    return out;
  }
  hand(p = this._player, filter) { return this.cards({ player: p, location: 'hand', filter }); }
  monsters(p = this._player, filter) { return this.cards({ player: p, location: 'monster', filter }); }
  spellTraps(p = this._player, filter) { return this.cards({ player: p, location: ['spell', 'field'], filter }); }
  grave(p = this._player, filter) { return this.cards({ player: p, location: 'grave', filter }); }
  banished(p = this._player, filter) { return this.cards({ player: p, location: 'banished', filter }); }
  deck(p = this._player, filter) { return this.cards({ player: p, location: 'deck', filter }); }
  extraDeck(p = this._player, filter) { return this.cards({ player: p, location: 'extra', filter }); }
  fieldSpell(p = this._player) { return this.cards({ player: p, location: 'field' })[0] || null; }
  lp(p = this._player) { return this._state(p).lp; }
  deckCount(p = this._player) { return this._state(p).deck.length; }
  freeMonsterZones(p = this._player) {
    const st = this._state(p);
    return st.field.monsterZones.filter((z) => !z).length + st.field.extraMonsterZones.filter((z) => !z).length;
  }
  freeSpellZones(p = this._player) { return this._state(p).field.spellTrapZones.filter((z) => !z).length; }
  canDraw(p = this._player, n = 1) { return this._state(p).deck.length >= n; }
  /** Top n cards of a player's deck (top first). Does not move them. */
  deckTop(p = this._player, n = 1) {
    const deck = this._state(p).deck;
    return deck.slice(-n).reverse().map((c) => this.host.handle(c));
  }
  /** Find a card anywhere by its uid (stored in flags / events). */
  find(uid) {
    for (const raw of this.host.allCards()) if (raw.instanceId === uid) return this.host.handle(raw);
    const mat = this.duel.findMaterialRaw ? this.duel.findMaterialRaw(uid) : null;
    return mat ? this.host.handle(mat) : null;
  }
  /** The attack currently being declared: { attacker, target (or null for direct), player } */
  get attack() {
    const a = this.duel.currentAttack;
    return a ? { attacker: this.host.handle(a.attacker), target: a.target ? this.host.handle(a.target) : null, player: a.player } : null;
  }
  /** The chain so far as handles; useful in responses: g.chainLink.card */
  get chain() { return this.host.chain.map((l) => ({ card: this.host.handle(l.card), player: l.player, effect: l.effect, negated: l.negated })); }

  // ----------------------------------------------------------------- actions
  draw(p = this._player, n = 1) { return this.duel.drawCards(this._state(p), n, { reason: 'effect' }).map((c) => this.host.handle(c)); }
  mill(p = this._player, n = 1) {
    const st = this._state(p);
    const taken = [];
    for (let i = 0; i < n && st.deck.length; i++) {
      const card = st.deck[st.deck.length - 1];
      this.duel.moveCard(card, 'grave', { reason: 'effect', by: this._player });
      taken.push(this.host.handle(card));
    }
    return taken;
  }
  damage(p, amount, { reason = 'effect' } = {}) { return this.duel.changeLP(p, -Math.abs(amount), { reason, by: this._player }); }
  heal(p, amount) { return this.duel.changeLP(p, Math.abs(amount), { reason: 'effect', by: this._player }); }
  setLP(p, value) { return this.duel.changeLP(p, value - this.lp(p), { reason: 'effect', by: this._player }); }
  /** Destroy cards by effect. Returns the cards that were actually destroyed (indestructible ones are skipped). */
  destroy(cards, { reason = 'effect' } = {}) {
    return [].concat(cards).filter(Boolean).filter((h) => this.duel.destroyCard(h.raw, { reason, by: this._player })).map((h) => h);
  }
  sendToGrave(cards, { reason = 'effect' } = {}) {
    return [].concat(cards).filter(Boolean).filter((h) => this.duel.moveCard(h.raw, 'grave', { reason, by: this._player })).map((h) => h);
  }
  discard(cards, { reason = 'effect' } = {}) { return this.sendToGrave(cards, { reason: reason === 'cost' ? 'cost' : 'discard' }); }
  banish(cards, { faceDown = false, reason = 'effect' } = {}) {
    return [].concat(cards).filter(Boolean).filter((h) => this.duel.moveCard(h.raw, 'banished', { reason, faceDown, by: this._player })).map((h) => h);
  }
  toHand(cards, { reason = 'effect' } = {}) {
    return [].concat(cards).filter(Boolean).filter((h) => this.duel.moveCard(h.raw, 'hand', { reason, by: this._player })).map((h) => h);
  }
  /** position: 'top' | 'bottom' | 'shuffle' */
  toDeck(cards, { position = 'shuffle', reason = 'effect' } = {}) {
    const moved = [].concat(cards).filter(Boolean).filter((h) => this.duel.moveCard(h.raw, 'deck', { reason, position, by: this._player }));
    if (position === 'shuffle') for (const p of new Set(moved.map((h) => h.owner))) this.shuffle(p);
    return moved;
  }
  /** Send Extra Deck monsters back to the Extra Deck. Returns the cards that moved. */
  toExtraDeck(cards) {
    return [].concat(cards).filter(Boolean).filter((h) => h.isExtraDeckMonster() && this.duel.moveCard(h.raw, 'extra', { reason: 'effect', by: this._player })).map((h) => h);
  }
  /** Special Summon from anywhere. opts: { player, position: 'attack'|'defense', faceUp, summonType } . Returns handle or null. */
  specialSummon(card, { player = this._player, position = 'attack', faceUp = true, summonType = 'special' } = {}) {
    const h = card.raw ? card : this.host.handle(card);
    return this.duel.specialSummonCard(h.raw, player, { position, faceUp, by: this._player, summonType }) ? h : null;
  }
  /** Tribute Summon a monster from the hand (script effect; e.g. "Tribute Summon this card"). */
  tributeSummon(card, tributes = []) {
    const h = card.raw ? card : this.host.handle(card);
    return this.duel.scriptTributeSummon(this._player, h.raw, [].concat(tributes).filter(Boolean).map((t) => (t.raw ? t.raw : t)));
  }
  /** Normal Summon a monster from the hand without tributes (script effect). */
  normalSummon(card) {
    const h = card.raw ? card : this.host.handle(card);
    return this.duel.scriptNormalSummon(this._player, h.raw, []);
  }
  /** Special Summon a Token to the field. spec: { name, atk, def, level, attribute, race, position, type } */
  createToken(spec = {}, player = this._player) {
    const raw = this.duel.scriptToken(player, spec);
    return raw ? this.host.handle(raw) : null;
  }
  /** Fusion/Synchro/Xyz/Link/Ritual Summon a monster using the given materials. */
  extraSummon(kind, target, materials = [], opts = {}) {
    const h = target.raw ? target : this.host.handle(target);
    return this.duel.scriptExtraSummon(this._player, h.raw, [].concat(materials).filter(Boolean).map((m) => (m.raw ? m.raw : m)), kind, opts);
  }
  /** Pendulum Summon monsters from the hand (and face-up Extra Deck) whose Levels are between the scales. */
  pendulumSummon(cards = [], opts = {}) {
    return this.duel.scriptPendulumSummon(this._player, [].concat(cards).filter(Boolean).map((c) => (c.raw ? c.raw : c)), opts);
  }
  /** Set a Spell/Trap or monster from hand/deck/GY face-down on the field. */
  setCard(card, opts = {}) {
    const h = card.raw ? card : this.host.handle(card);
    return this.duel.scriptSetCard(this._player, h.raw, opts);
  }
  /** Place a card on the top or bottom of its owner's Deck (no shuffle). */
  placeOnDeck(card, position = 'top') { return this.toDeck(card, { position }); }
  /** Move a monster to the other player's field. */
  changeControl(card, toPlayer = this.opponent) {
    const h = card.raw ? card : this.host.handle(card);
    return this.duel.scriptChangeControl(h.raw, toPlayer);
  }
  /** Counters (A-Counter, Spell Counter, ...) */
  addCounter(card, kind = 'counter', n = 1) {
    const h = card.raw ? card : this.host.handle(card);
    h.raw.counterMap = h.raw.counterMap || {};
    h.raw.counterMap[kind] = (h.raw.counterMap[kind] || 0) + n;
    this.duel.script.emit('counter_added', { cards: [h.raw], card: h.raw, counter: kind, amount: n, player: this._player });
    return h.raw.counterMap[kind];
  }
  removeCounter(card, kind = 'counter', n = 1) {
    const h = card.raw ? card : this.host.handle(card);
    h.raw.counterMap = h.raw.counterMap || {};
    const had = h.raw.counterMap[kind] || 0;
    h.raw.counterMap[kind] = Math.max(0, had - n);
    this.duel.script.emit('counter_removed', { cards: [h.raw], card: h.raw, counter: kind, amount: Math.min(had, n), player: this._player });
    return h.raw.counterMap[kind];
  }
  counterCount(card, kind) {
    const h = card.raw ? card : this.host.handle(card);
    const map = h.raw.counterMap || {};
    if (kind) return map[kind] || 0;
    return Object.values(map).reduce((a, b) => a + b, 0);
  }
  /** Change a monster's Level (permanent or until end of turn). */
  setLevel(card, level, { duration = 'permanent' } = {}) {
    const h = card.raw ? card : this.host.handle(card);
    this.host.addMod(h.raw, { setLevel: Math.max(0, level), until: duration, source: this._card?.instanceId });
  }
  modifyLevel(card, delta, { duration = 'end_turn' } = {}) {
    const h = card.raw ? card : this.host.handle(card);
    this.host.addMod(h.raw, { level: delta, until: duration, source: this._card?.instanceId });
  }
  /** Attach cards to an Xyz Monster as material. */
  attachMaterial(target, cards) {
    return this.duel.scriptAttachMaterial(target.raw ? target.raw : target, [].concat(cards).filter(Boolean).map((c) => (c.raw ? c.raw : c)));
  }
  /** Detach N Xyz materials from a monster (send to GY). */
  detachMaterial(card, n = 1) {
    return this.duel.scriptDetachMaterial(card.raw ? card.raw : card, n);
  }
  changePosition(card, position) { return this.duel.setCardPosition(card.raw, position); }
  flipFaceUp(card) { return this.duel.flipCard(card.raw, { by: this._player }); }
  shuffle(p = this._player) { const st = this._state(p); st.deck = this.duel.shuffleArray(st.deck); }
  /** Reveal cards to both players (adds a log line). */
  reveal(cards) { this.log(`Revealed: ${[].concat(cards).map((c) => c.name).join(', ')}`); }

  // ---- stat & rule modifiers
  /** g.modifyStat(card, { atk = 500, def = 0 }, { duration = 'end_turn' | 'end_phase' | 'permanent' }) */
  modifyStat(card, { atk = 0, def = 0, setAtk, setDef } = {}, { duration = 'end_turn' } = {}) {
    this.host.addMod(card.raw, { atk, def, setAtk, setDef, until: duration, source: this._card?.instanceId });
  }
  /** Temporary rule flags: 'cannot_attack', 'cannot_change_position', 'cannot_be_targeted', 'indestructible_battle', 'indestructible_effect' */
  addProp(card, prop, { duration = 'end_turn' } = {}) { this.host.addMod(card.raw, { prop, until: duration, source: this._card?.instanceId }); }
  /** Until the end of this turn `player` takes no battle damage. */
  noBattleDamage(p) { this.duel.noBattleDamage = { ...(this.duel.noBattleDamage || {}), [p]: this.duel.turnNumber }; }
  negateAttack() { if (this.duel.currentAttack) this.duel.currentAttack.negated = true; }
  /** Negate the chain link we are responding to (counter traps etc.). With destroy: true also destroy its card. */
  negate(link = this.chainLink, { destroy = false } = {}) {
    if (!link) return false;
    link = link.raw || link;
    link.negated = true;
    this.log(`${link.card.name}'s activation was negated`);
    this.duel.fx('negate', { instanceId: link.card.instanceId, cardId: link.card.cardId, name: link.card.name });
    if (destroy && link.card.location !== CardLocation.GRAVEYARD) this.duel.destroyCard(link.card, { reason: 'effect', by: this._player });
    return true;
  }

  // ------------------------------------------------------------------ targets
  get targets() { return this._targets.map((c) => this.host.handle(c)).filter((h) => this.host.stillValid(h.raw, this.link)); }
  setTargets(cards) { this._targets = [].concat(cards).filter(Boolean).map((h) => h.raw); }

  // ------------------------------------------------------------------ prompts
  /**
   * Ask a player to pick cards. Returns an array of handles (empty if none can be chosen).
   * { player, from: handles, min = 1, max = 1, title }
   */
  async selectCards({ player = this._player, from, min = 1, max = 1, title = 'Select cards' } = {}) {
    const pool = (from || []).filter(Boolean);
    if (pool.length === 0) return [];
    min = Math.min(min, pool.length);
    max = Math.min(Math.max(max, min), pool.length);
    if (min === pool.length && min === max && player === 'ai') return pool; // nothing to decide
    const res = await this.host.ask(player, { type: 'select_card', message: title, cards: pool, min, max, source: this._card });
    const ids = new Set(res.cards || []);
    const picked = pool.filter((h) => ids.has(h.uid)).slice(0, max);
    return picked.length >= min ? picked : pool.slice(0, min);
  }
  /** Like selectCards but skips cards that cannot be targeted and records the choice as this effect's targets. */
  async selectTargets(opts = {}) {
    const from = (opts.from || []).filter((h) => !this.host.hasProp(h.raw, 'cannot_be_targeted'));
    const picked = await this.selectCards({ ...opts, from });
    this.setTargets(picked);
    return picked;
  }
  async confirm(player = this._player, message = 'Activate this effect?') {
    const res = await this.host.ask(player, { type: 'yes_no', message, source: this._card });
    return !!res.yes;
  }
  /** Returns the chosen option as a 1-based position (Lua style): options = {"Draw 1 card", "Gain 500 LP"} -> 1 or 2 */
  async selectOption(player = this._player, options = [], message = 'Choose an option') {
    if (options.length <= 1) return 1;
    const res = await this.host.ask(player, { type: 'select_effect', message, options: options.map((d, i) => ({ index: i, description: d, canActivate: true })), source: this._card });
    return Math.max(0, Math.min(options.length - 1, res.index ?? 0)) + 1;
  }
  /** Returns 'attack' or 'defense' */
  async selectPosition(player = this._player, card = this._card && this.card) {
    const res = await this.host.ask(player, { type: 'select_position', message: `Choose a battle position${card ? ` for ${card.name}` : ''}`, source: card?.raw });
    return res.defense ? 'defense' : 'attack';
  }

  // -------------------------------------------------------------------- misc
  flag(card, key) { return (card.raw.flags || {})[key]; }
  setFlag(card, key, value) { card.raw.flags = { ...(card.raw.flags || {}), [key]: value }; }
  random(n) { return Math.floor(Math.random() * n); }
  log(text) { this.duel.logAction(this.duel.nameOf(this._player), 'effect', text); }
}

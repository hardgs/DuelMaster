// Test kit for card scripts: builds a real DuelEngine, lets a test place cards anywhere, answer prompts and run actions.
//   const sim = await Sim.create();
//   const bug = sim.give(2, 54652250, 'monster', { faceUp: false });
//   await sim.flip(...)  /  await sim.activate(1, card)  ...
import { initializeDatabase, getDbInstance } from '../../database/init.js';
import { loadProtobuf, ActionType, CardLocation, Phase } from '../../websocket/protobuf.js';
import { loadScripts } from './registry.js';
import { DuelEngine } from '../duel.js';

let ready = null;
export function boot() {
  if (!ready) ready = (async () => { await initializeDatabase(); await loadProtobuf(); await loadScripts({ log: false }); return getDbInstance(); })();
  return ready;
}

const FILLER = 89631139; // Blue-Eyes White Dragon: 40 of them make a harmless deck

export class Sim {
  static async create({ filler = FILLER } = {}) {
    const db = await boot();
    return new Sim(db, filler);
  }

  constructor(db, filler) {
    const deck = { id: 1, name: 'test', cards_json: JSON.stringify([{ card_id: filler, count: 40, deck_section: 'main' }]) };
    this.duel = new DuelEngine('sim', { userId: 1, username: 'A' }, { userId: 2, username: 'B' }, deck, false, 'normal', db, { ...deck, id: 2 });
    this.d = this.duel;
    this.queue = []; // answers for prompts, consumed in order: (req) => response
    this.prompts = []; // every prompt that was asked (for assertions)
    this.d.promptFn = async (player, req) => {
      this.prompts.push({ player, ...req });
      const next = this.queue.shift();
      return next ? next(req) : this.d.script.autoAnswer({ ...req, player: 'ai', type: req.type });
    };
    this.d.turnNumber = 2; // attacks are allowed from the second turn on
    this.clearHand(1); this.clearHand(2);
  }

  st(p) { return this.d.getPlayerState(p); }
  clearHand(p) { this.st(p).hand = []; }

  /** Put a new card instance of `id` into a zone for player p. loc: hand|monster|spell|field|grave|banished|deck */
  give(p, id, loc = 'hand', { faceUp, position = 'attack' } = {}) {
    const raw = this.d.createCardInstance(id, p);
    if (!raw) throw new Error(`card ${id} is not in the card pool`);
    const st = this.st(p);
    switch (loc) {
      case 'hand': raw.location = CardLocation.HAND; raw.faceUp = true; st.hand.push(raw); break;
      case 'monster': {
        const i = st.field.monsterZones.findIndex((z) => z === null);
        raw.location = CardLocation.MONSTER_ZONE; raw.locationIndex = i; raw.faceUp = faceUp ?? true;
        raw.inDefense = position === 'defense'; raw.summonedTurn = -5;
        st.field.monsterZones[i] = raw; break;
      }
      case 'spell': {
        const i = st.field.spellTrapZones.findIndex((z) => z === null);
        raw.location = CardLocation.SPELL_TRAP_ZONE; raw.locationIndex = i; raw.faceUp = faceUp ?? false; raw.setTurn = -5;
        st.field.spellTrapZones[i] = raw; break;
      }
      case 'field': raw.location = CardLocation.FIELD_ZONE; raw.locationIndex = 0; raw.faceUp = faceUp ?? true; st.field.fieldZone = raw; break;
      case 'grave': raw.location = CardLocation.GRAVEYARD; raw.faceUp = true; st.graveyard.push(raw); break;
      case 'banished': raw.location = CardLocation.BANISHED; raw.faceUp = true; st.banished.push(raw); break;
      case 'deck': raw.location = CardLocation.DECK; raw.faceUp = false; st.deck.push(raw); break;
      case 'extra': raw.location = CardLocation.EXTRA_DECK; raw.faceUp = false; st.extraDeck.push(raw); break;
      default: throw new Error(`bad location ${loc}`);
    }
    return raw;
  }

  /** Queue answers for upcoming prompts. Each is a function (req) => response, or a shorthand: */
  answer(...fns) { this.queue.push(...fns); return this; }
  pick(...cards) { return (req) => ({ cards: cards.map((c) => c.instanceId) }); }
  yes() { return () => ({ yes: true }); }
  no() { return () => ({ yes: false }); }
  chain(index = 0) { return () => ({ yes: true, index }); }
  pass() { return () => ({ yes: false }); }

  turnOf(p, phase = Phase.MAIN_1) { this.d.currentTurn = p; this.d.turnPlayer = this.st(p); this.d.nonTurnPlayer = this.st(this.d.opponentOf(p)); this.d.currentPhase = phase; return this; }

  async act(p, action) { return this.d.processAction(p, action); }
  activate(p, raw) { return this.act(p, { type: ActionType.ACTIVATE, cardInstanceId: raw.instanceId }); }
  summon(p, raw, extra = {}) { return this.act(p, { type: ActionType.SUMMON, cardInstanceId: raw.instanceId, zoneIndex: 0, ...extra }); }
  set(p, raw) { return this.act(p, { type: ActionType.SET, cardInstanceId: raw.instanceId, zoneIndex: 0 }); }
  flipSummon(p, raw) { return this.act(p, { type: ActionType.FLIP_SUMMON, cardInstanceId: raw.instanceId }); }
  attack(p, attacker, target = null) { return this.act(p, { type: ActionType.ATTACK, attackerId: attacker.instanceId, targetId: target ? target.instanceId : 0 }); }
  endPhase(p) { return this.act(p, { type: ActionType.END_PHASE }); }

  // ---- inspection
  names(p, loc) { return this.d.cardsIn(this.st(p), [loc]).map((c) => c.name); }
  count(p, loc) { return this.d.cardsIn(this.st(p), [loc]).length; }
  where(raw) { return { [CardLocation.HAND]: 'hand', [CardLocation.MONSTER_ZONE]: 'monster', [CardLocation.SPELL_TRAP_ZONE]: 'spell', [CardLocation.FIELD_ZONE]: 'field', [CardLocation.GRAVEYARD]: 'grave', [CardLocation.BANISHED]: 'banished', [CardLocation.DECK]: 'deck', [CardLocation.EXTRA_DECK]: 'extra' }[raw.location]; }
  lp(p) { return this.st(p).lp; }
  atk(raw) { return this.d.atk(raw); }
  def(raw) { return this.d.def(raw); }
}

export { ActionType, Phase, CardLocation };

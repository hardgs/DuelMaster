// Yu-Gi-Oh! Duel Engine - Core Game Logic
import { ActionType, ActionName, Phase, CardLocation, PromptType } from '../websocket/protobuf.js';

const TURN_MS = 90 * 1000;
import { ScriptHost } from './scripting/host.js';
import { ops } from './scripting/ops.js';
import { chooseAction, isExtra } from './ai.js';

export class DuelEngine {
  constructor(duelId, player1, player2, deck1, isAI, difficulty, db, deck2 = null) {
    this.nextInstanceId = 1;
    this.script = new ScriptHost(this);
    this.promptFn = null; // (playerId, request) => Promise<response>; set by the WebSocket layer
    this.notify = null; // () => void; pushes the current state to the players mid-resolution
    this.waiting = null;
    this.currentAttack = null;
    this.busy = false;
    this.turnNumber = 0; // increments every turn change (turnCount only counts full rounds)
    this.id = duelId;
    this.db = db;
    this.isAI = isAI;
    this.difficulty = difficulty || 'normal';
    this.ended = false;
    this.winnerId = null;
    this.turnCount = 0;
    this.actionLog = [];
    this.pendingPrompt = null;
    this.coinsAwarded = 0;
    this.events = []; // visual events since the last push to the clients (drive duel animations)
    
    // Players
    this.player1Id = player1.userId;
    this.player1Name = player1.username;
    this.player1 = this.createPlayerState(player1, deck1, true);
    
    if (player2) {
      this.player2Id = player2.userId;
      this.player2Name = player2.username;
      this.player2 = this.createPlayerState(player2, deck2 || deck1, false);
      this.players = new Set([this.player1Id, this.player2Id]);
      this.aiPlayer = null;
    } else {
      this.player2Id = 'ai';
      this.player2Name = `AI (${this.difficulty})`;
      this.player2 = this.createAIState();
      this.players = new Set([this.player1Id]);
      this.aiPlayer = this.player1Id; // AI plays as player2
    }
    
    // Game state
    this.currentTurn = this.player1Id; // Player 1 starts
    this.turnDeadline = Date.now() + TURN_MS;
    this.currentPhase = Phase.MAIN_1; // turn 1 player does not draw; draw/standby are resolved automatically
    this.turnPlayer = this.player1;
    this.nonTurnPlayer = this.player2;
    
    // Initialize decks
    this.initializeDeck(this.player1, deck1);
    if (!isAI) {
      this.initializeDeck(this.player2, deck2 || deck1);
    } else {
      this.initializeAIDeck();
    }
    
    // Draw opening hands (5 cards)
    for (let i = 0; i < 5; i++) {
      this.drawCard(this.player1);
      this.drawCard(this.player2);
    }
    
    // Log start
    this.logAction(this.player1Name, 'Duel started', `LP: ${this.player1LP}`);
  }
  
  // LP lives on the player states; these keep the old property names in sync (they used to be
  // set once to 8000 and never updated, so every duel was stored as 8000 LP).
  get player1LP() { return this.player1.lp; }
  get player2LP() { return this.player2.lp; }

  createPlayerState(player, deck, isPlayer1) {
    return {
      userId: player.userId,
      username: player.username,
      lp: 8000,
      deck: [],
      hand: [],
      field: {
        monsterZones: Array(5).fill(null),
        spellTrapZones: Array(5).fill(null),
        fieldZone: null,
        extraMonsterZones: Array(2).fill(null),
      },
      graveyard: [],
      banished: [],
      extraDeck: [],
      isPlayer1,
      hasNormalSummoned: false,
      hasSetThisTurn: false,
      attackedThisTurn: new Set(),
      changedPosition: new Set(),
    };
  }
  
  createAIState() {
    return {
      userId: 'ai',
      username: 'AI',
      lp: 8000,
      deck: [],
      hand: [],
      field: {
        monsterZones: Array(5).fill(null),
        spellTrapZones: Array(5).fill(null),
        fieldZone: null,
        extraMonsterZones: Array(2).fill(null),
      },
      graveyard: [],
      banished: [],
      extraDeck: [],
      isPlayer1: false,
      isAI: true,
      hasNormalSummoned: false,
      hasSetThisTurn: false,
      attackedThisTurn: new Set(),
      changedPosition: new Set(),
    };
  }
  
  initializeDeck(playerState, deck) {
    // Parse deck cards
    const mainCards = [];
    try {
      const cardsJson = JSON.parse(deck.cards_json || '[]');
      for (const dc of cardsJson) {
        if (dc.deck_section === 'main') {
          for (let i = 0; i < dc.count; i++) {
            mainCards.push(this.createCardInstance(dc.card_id, playerState.userId));
          }
        } else if (dc.deck_section === 'extra') {
          for (let i = 0; i < dc.count; i++) {
            playerState.extraDeck.push(this.createCardInstance(dc.card_id, playerState.userId));
          }
        }
      }
    } catch (e) {
      console.error('Deck parse error:', e);
    }
    
    // Shuffle deck
    playerState.deck = this.shuffleArray(mainCards);
  }
  
  initializeAIDeck() {
    // Stronger monsters and a few power cards above easy difficulty
    const get = (where, n) => {
      const stmt = this.db.prepare(`SELECT id FROM cards WHERE ${where} ORDER BY RANDOM() LIMIT 200`);
      const ids = [];
      while (stmt.step()) ids.push(stmt.getAsObject().id);
      stmt.free();
      return ids.map((id) => this.createCardInstance(id, 'ai')).filter((c) => c && !isExtra(c)).slice(0, n);
    };
    const basic = 'is_monster = 1 AND level <= 4 AND atk <= 1800';
    const min = this.difficulty === 'hard' || this.difficulty === 'expert' ? 1600 : 1300;
    const deck = this.difficulty === 'easy' ? [] : [
      ...get(`is_monster = 1 AND level <= 4 AND atk BETWEEN ${min} AND 2100`, 28),
      ...get('is_monster = 1 AND level BETWEEN 5 AND 8 AND atk >= 2200', 7),
      ...get("name IN ('Raigeki', 'Monster Reborn', 'Pot of Greed', 'Mirror Force', 'Trap Hole')", 5),
    ];
    if (deck.length < 40) deck.push(...get(basic, 40 - deck.length));
    this.player2.deck = this.shuffleArray(deck);
  }
  
  createCardInstance(cardId, owner) {
    // Use sql.js API
    const stmt = this.db.prepare('SELECT * FROM cards WHERE id = ?');
    stmt.bind([cardId]);
    let cardData = null;
    if (stmt.step()) {
      cardData = stmt.getAsObject();
    }
    stmt.free();
    if (!cardData) return null;
    
    return {
      instanceId: this.nextInstanceId++,
      cardId: cardData.id,
      owner,
      name: cardData.name,
      type: cardData.type,
      frameType: cardData.frame_type,
      desc: cardData.desc,
      race: cardData.race,
      attribute: cardData.attribute,
      level: cardData.level || 0,
      atk: cardData.atk || 0,
      def: cardData.def || 0,
      isMonster: cardData.is_monster,
      isSpell: cardData.is_spell,
      isTrap: cardData.is_trap,
      isNormal: cardData.is_normal,
      isEffect: cardData.is_effect,
      isRitual: cardData.is_ritual,
      isFusion: cardData.is_fusion,
      isSynchro: cardData.is_synchro,
      isXyz: cardData.is_xyz,
      isLink: cardData.is_link,
      isPendulum: cardData.is_pendulum,
      isTuner: !!cardData.is_tuner,
      isContinuous: cardData.race === 'Continuous',
      isField: cardData.race === 'Field',
      isQuickPlay: cardData.race === 'Quick-Play',
      linkRating: cardData.link_rating,
      linkMarkers: cardData.link_markers ? JSON.parse(cardData.link_markers) : [],
      pendulumScale: cardData.pendulum_scale,
      faceUp: false,
      inDefense: false,
      location: CardLocation.DECK,
      locationIndex: -1,
      materials: [],
      overlayCount: 0,
      counters: [],
    };
  }
  
  shuffleArray(array) {
    const arr = [...array];
    for (let i = arr.length - 1; i > 0; i--) {
      const j = Math.floor(Math.random() * (i + 1));
      [arr[i], arr[j]] = [arr[j], arr[i]];
    }
    return arr;
  }
  
  
  
  
  // ============================================
  // ACTION PROCESSING
  // ============================================
  
  // One action at a time: while a chain resolves (and prompts are open) further actions are refused.
  async processAction(playerId, action) {
    if (this.busy) return { success: false, error: 'Please wait, a chain is resolving' };
    this.busy = true;
    try {
      const result = await this._processAction(playerId, action);
      if (result.success) await this.script.flush();
      return { ...result, actionLog: result.success ? this.actionLog[this.actionLog.length - 1] : null };
    } finally {
      this.busy = false;
    }
  }

  async _processAction(playerId, action) {
    const playerState = this.getPlayerState(playerId);
    const opponentState = this.getOpponentState(playerId);
    
    if (!playerState) {
      return { success: false, error: 'Invalid player' };
    }
    
    // Check if it's player's turn
    if (this.currentTurn !== playerId) {
      return { success: false, error: 'Not your turn' };
    }
    
    // Phase rules: summons/sets/activations in a Main Phase, attacks in the Battle Phase
    const MAIN_ACTIONS = [
      ActionType.SUMMON, ActionType.SET, ActionType.ACTIVATE, ActionType.CHANGE_POSITION, ActionType.SPECIAL_SUMMON,
      ActionType.FLIP_SUMMON, ActionType.XYZ_SUMMON, ActionType.SYNCHRO_SUMMON, ActionType.LINK_SUMMON,
      ActionType.FUSION_SUMMON, ActionType.RITUAL_SUMMON, ActionType.PENDULUM_SUMMON, ActionType.PENDULUM_SET,
    ];
    // Automatic phases: an attack opens the Battle Phase; any other move made after it opens Main Phase 2
    const phaseBefore = this.currentPhase;
    if (!this.ended && ((action.type === ActionType.ATTACK && phaseBefore === Phase.MAIN_1 && this.turnNumber > 0)
      || (MAIN_ACTIONS.includes(action.type) && phaseBefore === Phase.BATTLE))) {
      this.advancePhase();
      await this.script.flush();
    }
    const inMain = this.currentPhase === Phase.MAIN_1 || this.currentPhase === Phase.MAIN_2;
    if (MAIN_ACTIONS.includes(action.type) && !inMain) {
      return { success: false, error: 'You can only do that during a Main Phase' };
    }
    if (action.type === ActionType.ATTACK && this.currentPhase !== Phase.BATTLE) {
      return { success: false, error: 'You can only attack during the Battle Phase' };
    }
    if (this.ended) return { success: false, error: 'The duel is over' };

    let result = { success: false };
    
    switch (action.type) {
      case ActionType.SUMMON:
        result = this.processSummon(playerState, opponentState, action);
        break;
      case ActionType.SPECIAL_SUMMON:
        result = this.processSpecialSummon(playerState, opponentState, action);
        break;
      case ActionType.FLIP_SUMMON:
        result = this.processFlipSummon(playerState, action);
        break;
      case ActionType.XYZ_SUMMON:
        result = this.processXYZSummon(playerState, opponentState, action);
        break;
      case ActionType.SYNCHRO_SUMMON:
        result = this.processSynchroSummon(playerState, opponentState, action);
        break;
      case ActionType.LINK_SUMMON:
        result = this.processLinkSummon(playerState, opponentState, action);
        break;
      case ActionType.FUSION_SUMMON:
        result = this.processFusionSummon(playerState, opponentState, action);
        break;
      case ActionType.RITUAL_SUMMON:
        result = this.processRitualSummon(playerState, opponentState, action);
        break;
      case ActionType.PENDULUM_SUMMON:
        result = this.processPendulumSummon(playerState, opponentState, action);
        break;
      case ActionType.PENDULUM_SET:
        result = this.processPendulumSet(playerState, opponentState, action);
        break;
      case ActionType.SET:
        result = this.processSet(playerState, action);
        break;
      case ActionType.ACTIVATE:
        result = await this.processActivate(playerState, opponentState, action);
        break;
      case ActionType.ATTACK:
        result = await this.processAttack(playerState, opponentState, action);
        break;
      case ActionType.CHANGE_POSITION:
        result = this.processChangePosition(playerState, action);
        break;
      case ActionType.END_PHASE:
        result = await this.processEndPhase(playerState);
        break;
      case ActionType.SURRENDER:
        this.surrender(playerId);
        return { success: true, actionLog: this.createActionLog(playerId, 'surrender') };
      case ActionType.CHAIN:
        return { success: false, error: 'Chain responses are answered through prompts' };
      default:
        return { success: false, error: 'Unknown action type' };
    }
    
    // a rejected move must not leave the phase changed
    if (!result.success && action.type !== ActionType.END_PHASE) this.currentPhase = phaseBefore;

    if (result.success) {
      const acted = this.findCardAnywhere(playerState, action.cardInstanceId);
      if (acted) {
        const ev = { cards: [acted], card: acted, player: playerId };
        if (action.type === ActionType.SUMMON) { ev.summonType = (action.tributeIds && action.tributeIds.length) ? 'tribute' : 'normal'; this.script.emit(action.tributeIds && action.tributeIds.length ? 'tribute_summoned' : 'normal_summoned', ev); if (action.tributeIds && action.tributeIds.length) this.script.emit('normal_summoned', ev); }
        else if (action.type === ActionType.FLIP_SUMMON) { ev.summonType = 'flip'; this.script.emit('flip_summoned', ev); this.script.emit('flipped', ev); }
        else if (action.type === ActionType.SET || action.type === ActionType.PENDULUM_SET) { acted.setTurn = this.turnNumber; this.script.emit('set', ev); }
        else if ([ActionType.SPECIAL_SUMMON, ActionType.XYZ_SUMMON, ActionType.SYNCHRO_SUMMON, ActionType.LINK_SUMMON, ActionType.FUSION_SUMMON, ActionType.RITUAL_SUMMON, ActionType.PENDULUM_SUMMON].includes(action.type)) {
          const kindMap = { [ActionType.XYZ_SUMMON]: 'xyz', [ActionType.SYNCHRO_SUMMON]: 'synchro', [ActionType.LINK_SUMMON]: 'link', [ActionType.FUSION_SUMMON]: 'fusion', [ActionType.RITUAL_SUMMON]: 'ritual', [ActionType.PENDULUM_SUMMON]: 'pendulum' };
          ev.summonType = kindMap[action.type] || 'special';
          this.script.emit('special_summoned', ev);
          if (kindMap[action.type]) this.script.emit(kindMap[action.type] + '_summoned', ev);
        }
        // visual events for the duel animation layer
        const pid = typeof playerId === 'number' ? playerId : 0;
        const base = { instanceId: acted.instanceId, cardId: acted.cardId, name: acted.name, playerId: pid };
        if (action.type === ActionType.SUMMON) this.fx('summon', { ...base, text: 'normal' });
        else if (action.type === ActionType.SET || action.type === ActionType.PENDULUM_SET) this.fx('set', { ...base, hidden: action.type === ActionType.SET });
        else if (action.type === ActionType.FLIP_SUMMON) this.fx('flip', base);
        else if (action.type === ActionType.CHANGE_POSITION) this.fx('position', base);
      }
      // Log action
      const logEntry = this.createActionLog(playerId, (ActionName[action.type] || 'unknown').toLowerCase(), result.details);
      this.actionLog.push(logEntry);
      
      // Check win condition
      this.checkWinCondition();
    }
    
    return { success: result.success, error: result.error, details: result.details };
  }
  
  // In AI duels player2Id is the string 'ai'. 'ai' used to resolve to player1 (the HUMAN's state),
  // so the AI played with - and could act on - the human's cards.


  createActionLog(playerId, action, details) {
    return {
      turn: this.turnCount,
      phase: this.currentPhase,
      player_name: playerId === this.player1Id ? this.player1Name : this.player2Name,
      action,
      details,
      timestamp: Date.now(),
    };
  }
  
  logAction(playerName, action, details) {
    this.actionLog.push({
      turn: this.turnCount,
      phase: this.currentPhase,
      player_name: playerName,
      action,
      details,
      timestamp: Date.now(),
    });
  }
  
  // ============================================
  // SUMMON LOGIC
  // ============================================
  
  isSummonLocked(playerState) { return this.summonLock?.[playerState.userId] === this.turnNumber; }

  processSummon(playerState, opponentState, action) {
    if (this.isSummonLocked(playerState)) return { success: false, error: 'You cannot Normal Summon this turn' };
    // Normal summon: once per turn, from hand to monster zone
    if (playerState.hasNormalSummoned) {
      return { success: false, error: 'Already normal summoned this turn' };
    }
    
    const card = playerState.hand.find(c => c.instanceId === action.cardInstanceId);
    if (!card || !card.isMonster) {
      return { success: false, error: 'Invalid card' };
    }
    
    // Tributes: level 5-6 need 1, level 7+ need 2 (validated BEFORE anything is removed)
    let tributesNeeded = 0;
    if (card.level >= 5 && card.level <= 6) tributesNeeded = 1;
    else if (card.level >= 7) tributesNeeded = 2;

    const tributeCards = [...new Set(action.tributeIds || [])]
      .map((id) => this.findCardOnField(playerState, id))
      .filter((c) => c && c.isMonster && c.location === CardLocation.MONSTER_ZONE);
    if (tributeCards.length < tributesNeeded) {
      return { success: false, error: `Requires ${tributesNeeded} tribute(s)` };
    }
    const tributes = tributeCards.slice(0, tributesNeeded);

    const zones = playerState.field.monsterZones;
    const freeAfterTribute = (i) => zones[i] === null || tributes.includes(zones[i]);
    let zoneIndex = Number.isInteger(action.zoneIndex) ? action.zoneIndex : -1;
    if (zoneIndex < 0 || zoneIndex > 4 || !freeAfterTribute(zoneIndex)) {
      zoneIndex = zones.findIndex((_, i) => freeAfterTribute(i)); // chosen zone unusable -> first free one
    }
    if (zoneIndex === -1) {
      return { success: false, error: 'No available monster zone' };
    }

    for (const tc of tributes) {
      this.moveCard(tc, 'grave', { reason: 'tribute', by: playerState.userId });
    }

    playerState.hand = playerState.hand.filter(c => c.instanceId !== action.cardInstanceId);
    card.location = CardLocation.MONSTER_ZONE;
    card.locationIndex = zoneIndex;
    card.faceUp = true;
    card.inDefense = false;
    card.summonedTurn = this.turnNumber;
    playerState.field.monsterZones[zoneIndex] = card;
    playerState.hasNormalSummoned = true;

    return { 
      success: true, 
      details: `Normal summoned ${card.name} in attack position` 
    };
  }
  
  processSpecialSummon(playerState, opponentState, action) {
    if (this.isSummonLocked(playerState)) return { success: false, error: 'You cannot Special Summon this turn' };
    // Special summon (from hand, graveyard, banished, etc.)
    const card = this.findCardAnywhere(playerState, action.cardInstanceId);
    if (!card || !card.isMonster) {
      return { success: false, error: 'Invalid card for special summon' };
    }
    
    const zoneIndex = action.zoneIndex ?? playerState.field.monsterZones.findIndex(z => z === null);
    if (zoneIndex === -1) {
      return { success: false, error: 'No available monster zone' };
    }
    
    // Remove from current location
    this.removeFromLocation(playerState, card);
    
    card.location = CardLocation.MONSTER_ZONE;
    card.locationIndex = zoneIndex;
    card.faceUp = true;
    card.inDefense = action.inDefense || false;
    playerState.field.monsterZones[zoneIndex] = card;
    
    return { 
      success: true, 
      details: `Special summoned ${card.name} in ${card.inDefense ? 'defense' : 'attack'} position` 
    };
  }
  
  processFlipSummon(playerState, action) {
    const card = this.findCardOnField(playerState, action.cardInstanceId);
    if (!card || !card.isMonster || card.faceUp) {
      return { success: false, error: 'Cannot flip summon this card' };
    }
    
    if (card.summonedTurn === this.turnNumber) {
      return { success: false, error: 'Cannot flip summon the turn it was Set' };
    }
    if (playerState.changedPosition.has(card.instanceId)) {
      return { success: false, error: 'Card already changed position this turn' };
    }
    
    card.faceUp = true;
    card.inDefense = false; // Flip summon is always to attack position
    playerState.changedPosition.add(card.instanceId);
    
    // Flip effects fire from the 'flipped' event emitted after the action
    
    return { 
      success: true, 
      details: `Flip summoned ${card.name}` 
    };
  }
  
  // ============================================
  // EXTRA DECK SUMMON TYPES
  // ============================================
  
  processXYZSummon(playerState, opponentState, action) {
    const card = this.findCardAnywhere(playerState, action.cardInstanceId);
    if (!card || !card.isMonster || !card.isXyz) {
      return { success: false, error: 'Invalid card for Xyz Summon' };
    }
    
    const materials = action.materialIds?.map(id => this.findCardOnField(playerState, id)).filter(Boolean) || [];
    if (materials.length < 2) {
      return { success: false, error: 'Xyz Summon requires at least 2 materials' };
    }
    
    // Check if all materials have the same level as the Xyz monster's rank
    const rank = card.linkRating || card.level;
    for (const mat of materials) {
      if (mat.level !== rank) {
        return { success: false, error: `All materials must be Level ${rank} for this Xyz Summon` };
      }
    }
    
    const zoneIndex = action.zoneIndex ?? playerState.field.monsterZones.findIndex(z => z === null);
    if (zoneIndex === -1) {
      return { success: false, error: 'No available monster zone' };
    }
    
    // Remove materials from field and attach as overlay units
    this.materialRefs = this.materialRefs || {};
    for (const mat of materials) {
      this.removeFromField(playerState, mat);
      this.materialRefs[mat.instanceId] = mat;
      card.materials.push(mat.instanceId);
      card.overlayCount++;
    }
    
    // Remove from current location (hand/extra deck)
    this.removeFromLocation(playerState, card);
    
    card.location = CardLocation.MONSTER_ZONE;
    card.locationIndex = zoneIndex;
    card.faceUp = true;
    card.inDefense = false;
    playerState.field.monsterZones[zoneIndex] = card;
    
    return { 
      success: true, 
      details: `Xyz Summoned ${card.name} with ${materials.length} materials` 
    };
  }
  
  processSynchroSummon(playerState, opponentState, action) {
    const card = this.findCardAnywhere(playerState, action.cardInstanceId);
    if (!card || !card.isMonster || !card.isSynchro) {
      return { success: false, error: 'Invalid card for Synchro Summon' };
    }
    
    const materials = action.materialIds?.map(id => this.findCardOnField(playerState, id)).filter(Boolean) || [];
    if (materials.length < 2) {
      return { success: false, error: 'Synchro Summon requires at least 2 materials' };
    }
    
    // Exactly one Tuner + non-Tuner monsters whose Levels add up to the Synchro Monster's Level
    const tuners = materials.filter((m) => m.isTuner || m.typeIncludes?.('Tuner') || String(m.type || '').includes('Tuner') || String(m.humanType || '').includes('Tuner'));
    if (tuners.length !== 1) {
      return { success: false, error: 'A Synchro Summon needs exactly 1 Tuner monster among the materials' };
    }
    const totalLevel = materials.reduce((sum, m) => sum + (m.level || 0), 0);
    if (totalLevel !== card.level) {
      return { success: false, error: `Material levels must equal ${card.level}` };
    }
    
    const zoneIndex = action.zoneIndex ?? playerState.field.monsterZones.findIndex(z => z === null);
    if (zoneIndex === -1) {
      return { success: false, error: 'No available monster zone' };
    }
    
    // Remove materials
    for (const mat of materials) {
      this.removeFromField(playerState, mat);
      this.sendToGraveyard(playerState, mat);
    }
    
    // Remove from extra deck
    this.removeFromLocation(playerState, card);
    
    card.location = CardLocation.MONSTER_ZONE;
    card.locationIndex = zoneIndex;
    card.faceUp = true;
    card.inDefense = false;
    playerState.field.monsterZones[zoneIndex] = card;
    
    return { 
      success: true, 
      details: `Synchro Summoned ${card.name} using ${materials.length} materials` 
    };
  }
  
  processLinkSummon(playerState, opponentState, action) {
    const card = this.findCardAnywhere(playerState, action.cardInstanceId);
    if (!card || !card.isMonster || !card.isLink) {
      return { success: false, error: 'Invalid card for Link Summon' };
    }
    
    const materials = action.materialIds?.map(id => this.findCardOnField(playerState, id)).filter(Boolean) || [];
    const linkRating = card.linkRating || 0;
    
    if (materials.length !== linkRating && linkRating > 0) {
      return { success: false, error: `Link-${linkRating} requires exactly ${linkRating} materials` };
    }
    
    // Check if summoning to Extra Monster Zone or linked zone
    let zoneIndex = action.zoneIndex;
    if (zoneIndex === undefined) {
      // Try Extra Monster Zone first
      const emzIndex = playerState.field.extraMonsterZones.findIndex(z => z === null);
      if (emzIndex !== -1) {
        zoneIndex = emzIndex;
        // Mark as extra monster zone
        card.location = CardLocation.EXTRA_MONSTER_ZONE;
      } else {
        // Try linked zone (simplified)
        zoneIndex = playerState.field.monsterZones.findIndex(z => z === null);
        if (zoneIndex === -1) {
          return { success: false, error: 'No available zone for Link Summon' };
        }
        card.location = CardLocation.MONSTER_ZONE;
      }
    }
    
    // Remove materials
    for (const mat of materials) {
      this.removeFromField(playerState, mat);
      this.sendToGraveyard(playerState, mat);
    }
    
    // Remove from extra deck
    this.removeFromLocation(playerState, card);
    
    card.locationIndex = zoneIndex;
    card.faceUp = true;
    card.inDefense = false;
    
    if (card.location === CardLocation.EXTRA_MONSTER_ZONE) {
      playerState.field.extraMonsterZones[zoneIndex] = card;
    } else {
      playerState.field.monsterZones[zoneIndex] = card;
    }
    
    return { 
      success: true, 
      details: `Link Summoned ${card.name} (Link-${linkRating})` 
    };
  }
  
  processFusionSummon(playerState, opponentState, action) {
    const card = this.findCardAnywhere(playerState, action.cardInstanceId);
    if (!card || !card.isMonster || !card.isFusion) {
      return { success: false, error: 'Invalid card for Fusion Summon' };
    }
    
    const materials = action.materialIds?.map(id => this.findCardAnywhere(playerState, id)).filter(Boolean) || [];
    if (materials.length < 2) {
      return { success: false, error: 'Fusion Summon requires at least 2 materials' };
    }
    
    const zoneIndex = action.zoneIndex ?? playerState.field.monsterZones.findIndex(z => z === null);
    if (zoneIndex === -1) {
      return { success: false, error: 'No available monster zone' };
    }
    
    // Remove materials (from hand, field, graveyard)
    for (const mat of materials) {
      this.removeFromLocation(playerState, mat);
      this.sendToGraveyard(playerState, mat);
    }
    
    // Remove Polymerization if specified
    if (action.polymerizationId) {
      const poly = this.findCardAnywhere(playerState, action.polymerizationId);
      if (poly) {
        this.removeFromLocation(playerState, poly);
        this.sendToGraveyard(playerState, poly);
      }
    }
    
    // Remove from extra deck
    this.removeFromLocation(playerState, card);
    
    card.location = CardLocation.MONSTER_ZONE;
    card.locationIndex = zoneIndex;
    card.faceUp = true;
    card.inDefense = false;
    playerState.field.monsterZones[zoneIndex] = card;
    
    return { 
      success: true, 
      details: `Fusion Summoned ${card.name} using ${materials.length} materials` 
    };
  }
  
  processRitualSummon(playerState, opponentState, action) {
    const card = this.findCardAnywhere(playerState, action.cardInstanceId);
    if (!card || !card.isMonster || !card.isRitual) {
      return { success: false, error: 'Invalid card for Ritual Summon' };
    }
    
    const ritualSpell = this.findCardAnywhere(playerState, action.ritualSpellId);
    if (!ritualSpell || !ritualSpell.isSpell) {
      return { success: false, error: 'Ritual Spell required' };
    }
    
    const tributes = action.tributeIds?.map(id => this.findCardAnywhere(playerState, id)).filter(Boolean) || [];
    const totalLevel = tributes.reduce((sum, t) => sum + (t.level || 0), 0);
    
    if (totalLevel < card.level) {
      return { success: false, error: `Tribute levels must equal or exceed ${card.level}` };
    }
    
    const zoneIndex = action.zoneIndex ?? playerState.field.monsterZones.findIndex(z => z === null);
    if (zoneIndex === -1) {
      return { success: false, error: 'No available monster zone' };
    }
    
    // Remove tributes
    for (const trib of tributes) {
      this.removeFromLocation(playerState, trib);
      this.sendToGraveyard(playerState, trib);
    }
    
    // Remove Ritual Spell
    this.removeFromLocation(playerState, ritualSpell);
    this.sendToGraveyard(playerState, ritualSpell);
    
    // Remove from hand/deck
    this.removeFromLocation(playerState, card);
    
    card.location = CardLocation.MONSTER_ZONE;
    card.locationIndex = zoneIndex;
    card.faceUp = true;
    card.inDefense = false;
    playerState.field.monsterZones[zoneIndex] = card;
    
    return { 
      success: true, 
      details: `Ritual Summoned ${card.name}` 
    };
  }
  
  processPendulumSummon(playerState, opponentState, action) {
    const cardIds = action.cardInstanceIds || [];
    const zoneIndices = action.zoneIndices || [];
    
    if (cardIds.length === 0) {
      return { success: false, error: 'No cards to Pendulum Summon' };
    }
    
    if (cardIds.length !== zoneIndices.length) {
      return { success: false, error: 'Card count must match zone count' };
    }
    
    // Check if player has Pendulum Scales set
    const leftScale = playerState.field.spellTrapZones[0];
    const rightScale = playerState.field.spellTrapZones[4];
    
    if (!leftScale || !rightScale || !leftScale.isPendulum || !rightScale.isPendulum) {
      return { success: false, error: 'Pendulum Scales not set in both Pendulum Zones' };
    }
    
    const lowScale = Math.min(leftScale.pendulumScale || 0, rightScale.pendulumScale || 0);
    const highScale = Math.max(leftScale.pendulumScale || 0, rightScale.pendulumScale || 0);
    
    // Summon each card
    for (let i = 0; i < cardIds.length; i++) {
      const card = this.findCardAnywhere(playerState, cardIds[i]);
      if (!card || !card.isPendulum) {
        return { success: false, error: 'All cards must be Pendulum Monsters' };
      }
      
      if (card.level <= lowScale || card.level >= highScale) {
        return { success: false, error: `${card.name} level must be between ${lowScale} and ${highScale}` };
      }
      
      const zoneIndex = zoneIndices[i];
      if (zoneIndex < 0 || zoneIndex >= 5 || playerState.field.monsterZones[zoneIndex] !== null) {
        return { success: false, error: `Zone ${zoneIndex} not available` };
      }
      
      this.removeFromLocation(playerState, card);
      card.location = CardLocation.MONSTER_ZONE;
      card.locationIndex = zoneIndex;
      card.faceUp = true;
      card.inDefense = false;
      playerState.field.monsterZones[zoneIndex] = card;
    }
    
    return { 
      success: true, 
      details: `Pendulum Summoned ${cardIds.length} monster(s)` 
    };
  }
  
  // ============================================
  // SET LOGIC
  // ============================================
  
  // Place a Pendulum Monster from the hand in one of the two Pendulum Zones (the outer Spell/Trap Zones)
  processPendulumSet(playerState, action) {
    const card = playerState.hand.find((c) => c.instanceId === action.cardInstanceId);
    if (!card || !card.isMonster || !card.isPendulum) return { success: false, error: 'Only a Pendulum Monster can be placed in a Pendulum Zone' };
    const zoneIndex = action.zoneIndex === 4 ? 4 : 0;
    if (playerState.field.spellTrapZones[zoneIndex]) return { success: false, error: 'That Pendulum Zone is occupied' };
    if (!this.placeInPendulumZone(card, playerState.userId)) return { success: false, error: 'No free Pendulum Zone' };
    return { success: true, details: `Placed ${card.name} in the ${zoneIndex === 0 ? 'left' : 'right'} Pendulum Zone` };
  }

  processSet(playerState, action) {
    // Set monster or spell/trap face-down
    const card = playerState.hand.find(c => c.instanceId === action.cardInstanceId);
    if (!card) {
      return { success: false, error: 'Card not in hand' };
    }
    
    if (card.isMonster) {
      // Set monster
      if (playerState.hasNormalSummoned) {
        return { success: false, error: 'Already normal summoned/set this turn' };
      }
      
      let zoneIndex = Number.isInteger(action.zoneIndex) ? action.zoneIndex : -1;
      if (zoneIndex < 0 || zoneIndex > 4 || playerState.field.monsterZones[zoneIndex] !== null) zoneIndex = playerState.field.monsterZones.findIndex(z => z === null);
      if (zoneIndex === -1) {
        return { success: false, error: 'No available monster zone' };
      }
      
      if (card.level >= 5) return { success: false, error: 'High-level monsters cannot be Set without tributes' };
      playerState.hand = playerState.hand.filter(c => c.instanceId !== action.cardInstanceId);
      card.location = CardLocation.MONSTER_ZONE;
      card.locationIndex = zoneIndex;
      card.summonedTurn = this.turnNumber;
      card.faceUp = false;
      card.inDefense = true;
      playerState.field.monsterZones[zoneIndex] = card;
      playerState.hasNormalSummoned = true;
      
      return { success: true, details: `Set ${card.name} face-down` };
    } else {
      // Set spell/trap
      if (card.isField) {
        // Field spells use the field zone (a new one replaces the old)
        if (playerState.field.fieldZone) { const old = playerState.field.fieldZone; playerState.field.fieldZone = null; this.sendToGraveyard(playerState, old); }
        playerState.hand = playerState.hand.filter(c => c.instanceId !== action.cardInstanceId);
        card.location = CardLocation.FIELD_ZONE;
        card.locationIndex = 0;
        card.faceUp = false;
        playerState.field.fieldZone = card;
        playerState.hasSetThisTurn = true;
        return { success: true, details: `Set ${card.name} face-down` };
      }
      let zoneIndex = Number.isInteger(action.zoneIndex) ? action.zoneIndex : -1;
      if (zoneIndex < 0 || zoneIndex > 4 || playerState.field.spellTrapZones[zoneIndex] !== null) zoneIndex = playerState.field.spellTrapZones.findIndex(z => z === null);
      if (zoneIndex === -1) {
        return { success: false, error: 'No available spell/trap zone' };
      }
      
      playerState.hand = playerState.hand.filter(c => c.instanceId !== action.cardInstanceId);
      card.location = CardLocation.SPELL_TRAP_ZONE;
      card.locationIndex = zoneIndex;
      card.faceUp = false;
      playerState.field.spellTrapZones[zoneIndex] = card;
      playerState.hasSetThisTurn = true;
      
      return { success: true, details: `Set ${card.name} face-down` };
    }
  }
  
  // ============================================
  // ACTIVATE LOGIC
  // ============================================
  
  
  
  // ============================================
  // ATTACK LOGIC
  // ============================================
  
  
  
  // ============================================
  // POSITION CHANGE
  // ============================================
  
  processChangePosition(playerState, action) {
    const card = this.findCardOnField(playerState, action.cardInstanceId);
    if (!card || !card.isMonster || !card.faceUp) {
      return { success: false, error: 'Cannot change position of this card' };
    }
    
    if (card.summonedTurn === this.turnNumber) {
      return { success: false, error: 'Cannot change position the turn it was summoned' };
    }
    if (playerState.attackedThisTurn.has(card.instanceId)) {
      return { success: false, error: 'Cannot change position after attacking' };
    }
    if (playerState.changedPosition.has(card.instanceId)) {
      return { success: false, error: 'Already changed position this turn' };
    }
    
    if (card.inDefense === action.toDefense) {
      return { success: false, error: 'Already in that position' };
    }
    
    card.inDefense = action.toDefense;
    playerState.changedPosition.add(card.instanceId);
    
    return { 
      success: true, 
      details: `Changed ${card.name} to ${action.toDefense ? 'defense' : 'attack'} position` 
    };
  }
  
  // ============================================
  // PHASE MANAGEMENT
  // ============================================
  
  
  
  
  // ============================================
  // CHAIN / PROMPT HANDLING
  // ============================================
  
  
  // ============================================
  // AI HELPER METHODS FOR EXTRA DECK SUMMONS
  // ============================================
  
  tryXYZSummon(ai) {
    // Find rank 4 Xyz monsters in extra deck
    const xyzCandidates = ai.extraDeck.filter(c => c.isXyz && (c.linkRating || c.level) === 4);
    if (xyzCandidates.length === 0) return null;
    
    // Find 2+ level 4 monsters on field
    const level4Monsters = ai.field.monsterZones
      .filter(m => m && m.faceUp && !m.inDefense && m.level === 4)
      .slice(0, 5);
    
    if (level4Monsters.length >= 2) {
      const card = xyzCandidates[0];
      return {
        type: ActionType.XYZ_SUMMON,
        cardInstanceId: card.instanceId,
        zoneIndex: ai.field.monsterZones.findIndex(z => z === null),
        materialIds: level4Monsters.slice(0, 2).map(m => m.instanceId),
      };
    }
    return null;
  }
  
  trySynchroSummon(ai) {
    // Find Synchro monsters in extra deck
    const synchroCandidates = ai.extraDeck.filter(c => c.isSynchro);
    if (synchroCandidates.length === 0) return null;
    
    // Find tuner + non-tuner on field
    const isTuner = (m) => m.isTuner || String(m.type || '').includes('Tuner');
    const tuners = ai.field.monsterZones.filter(m => m && m.faceUp && isTuner(m));
    const nonTuners = ai.field.monsterZones.filter(m => m && m.faceUp && !isTuner(m));
    
    if (tuners.length >= 1 && nonTuners.length >= 1) {
      for (const card of synchroCandidates) {
        // Check if levels can match (simplified)
        const tuner = tuners[0];
        const nonTuner = nonTuners[0];
        if (tuner && nonTuner && (tuner.level + nonTuner.level) === card.level) {
          return {
            type: ActionType.SYNCHRO_SUMMON,
            cardInstanceId: card.instanceId,
            zoneIndex: ai.field.monsterZones.findIndex(z => z === null),
            materialIds: [tuner.instanceId, nonTuner.instanceId],
          };
        }
      }
    }
    return null;
  }
  
  tryLinkSummon(ai) {
    // Find Link monsters in extra deck
    const linkCandidates = ai.extraDeck.filter(c => c.isLink);
    if (linkCandidates.length === 0) return null;
    
    // Find face-up monsters on field
    const materials = ai.field.monsterZones.filter(m => m && m.faceUp);
    
    for (const card of linkCandidates) {
      const linkRating = card.linkRating || 2;
      if (materials.length >= linkRating) {
        // Check if can summon to Extra Monster Zone
        const emzIndex = ai.field.extraMonsterZones.findIndex(z => z === null);
        if (emzIndex !== -1) {
          return {
            type: ActionType.LINK_SUMMON,
            cardInstanceId: card.instanceId,
            zoneIndex: emzIndex,
            materialIds: materials.slice(0, linkRating).map(m => m.instanceId),
          };
        }
      }
    }
    return null;
  }
  
  tryFusionSummon(ai) {
    // Find Fusion monsters in extra deck
    const fusionCandidates = ai.extraDeck.filter(c => c.isFusion);
    if (fusionCandidates.length === 0) return null;
    
    // Find Polymerization in hand
    const poly = ai.hand.find(c => c.name?.toLowerCase().includes('polymerization'));
    if (!poly) return null;
    
    // Find materials on field/hand/graveyard (simplified)
    const materials = [
      ...ai.field.monsterZones.filter(m => m && m.faceUp),
      ...ai.hand.filter(c => c.isMonster),
    ];
    
    for (const card of fusionCandidates) {
      if (materials.length >= 2) {
        return {
          type: ActionType.FUSION_SUMMON,
          cardInstanceId: card.instanceId,
          zoneIndex: ai.field.monsterZones.findIndex(z => z === null),
          materialIds: materials.slice(0, 2).map(m => m.instanceId),
          polymerizationId: poly.instanceId,
        };
      }
    }
    return null;
  }
  
  getAIAction() {
    return chooseAction(this);
  }
  
  // ============================================
  // HELPER METHODS
  // ============================================
  
  findCardOnField(playerState, instanceId) {
    // Check monster zones
    for (const zone of playerState.field.monsterZones) {
      if (zone && zone.instanceId === instanceId) return zone;
    }
    // Check spell/trap zones
    for (const zone of playerState.field.spellTrapZones) {
      if (zone && zone.instanceId === instanceId) return zone;
    }
    // Check field zone
    if (playerState.field.fieldZone && playerState.field.fieldZone.instanceId === instanceId) {
      return playerState.field.fieldZone;
    }
    // Check extra monster zones
    for (const zone of playerState.field.extraMonsterZones) {
      if (zone && zone.instanceId === instanceId) return zone;
    }
    return null;
  }
  
  findCardAnywhere(playerState, instanceId) {
    // Check hand
    let card = playerState.hand.find(c => c.instanceId === instanceId);
    if (card) return card;
    
    // Check field
    card = this.findCardOnField(playerState, instanceId);
    if (card) return card;
    
    // Check graveyard
    card = playerState.graveyard.find(c => c.instanceId === instanceId);
    if (card) return card;
    
    // Check banished
    card = playerState.banished.find(c => c.instanceId === instanceId);
    if (card) return card;
    
    // Check extra deck
    card = playerState.extraDeck.find(c => c.instanceId === instanceId);
    if (card) return card;
    
    return null;
  }
  
  
  removeFromLocation(playerState, card) {
    switch (card.location) {
      case CardLocation.HAND:
        playerState.hand = playerState.hand.filter(c => c.instanceId !== card.instanceId);
        break;
      case CardLocation.GRAVEYARD:
        playerState.graveyard = playerState.graveyard.filter(c => c.instanceId !== card.instanceId);
        break;
      case CardLocation.BANISHED:
        playerState.banished = playerState.banished.filter(c => c.instanceId !== card.instanceId);
        break;
      case CardLocation.EXTRA_DECK:
        playerState.extraDeck = playerState.extraDeck.filter(c => c.instanceId !== card.instanceId);
        break;
      default:
        this.removeFromField(playerState, card);
    }
  }
  
  checkWinCondition() {
    if (this.player1.lp <= 0) {
      this.endDuel(this.player2Id);
    } else if (this.player2.lp <= 0) {
      this.endDuel(this.player1Id);
    }
    
    // Deck out
    if (this.player1.deck.length === 0 && this.currentTurn === this.player1Id && this.currentPhase === Phase.DRAW) {
      this.endDuel(this.player2Id);
    }
    if (this.player2.deck.length === 0 && this.currentTurn === this.player2Id && this.currentPhase === Phase.DRAW) {
      this.endDuel(this.player1Id);
    }
  }
  
  surrender(playerId) {
    const winnerId = playerId === this.player1Id ? this.player2Id : this.player1Id;
    this.endDuel(winnerId);
  }
  
  endDuel(winnerId) {
    if (this.ended) return; // first result wins (surrender + LP checks could both fire)
    this.ended = true;
    this.winnerId = winnerId;
  }

  // ============================================
  // STATE SERIALIZATION
  // ============================================
  
  getStateForPlayer(playerId) {
    // which of the viewer's cards have a usable effect right now (drives the Activate button)
    this._canActivate = new Set();
    const viewer = this.getPlayerState(playerId);
    if (viewer && !this.ended) {
      for (const raw of this.cardsIn(viewer, ['hand', 'monster', 'spell', 'field', 'grave'])) {
        if (this.script.hasScript(raw) && this.script.activatableEffects(raw, playerId).length) this._canActivate.add(raw.instanceId);
      }
    }
    const isPlayer1 = playerId === this.player1Id;
    const playerState = isPlayer1 ? this.player1 : this.player2;
    const opponentState = isPlayer1 ? this.player2 : this.player1;

    return {
      duelId: this.id,
      player: this.serializePlayer(playerState, true),
      opponent: this.serializePlayer(opponentState, false),
      // numeric user id; 0 means the AI (the proto field is an int64)
      currentTurn: typeof this.currentTurn === 'number' ? this.currentTurn : 0,
      currentPhase: this.currentPhase,
      turnCount: this.turnCount,
      timeRemaining: Math.max(0, Math.ceil((this.turnDeadline - Date.now()) / 1000)),
      isReplay: false,
      actionLog: this.actionLog.slice(-50).map((e) => ({
        turn: e.turn || 0,
        phase: e.phase || 0,
        playerName: String(e.playerName ?? e.player_name ?? ''),
        action: String(e.action || ''),
        details: typeof e.details === 'string' ? e.details : e.details ? JSON.stringify(e.details) : '',
        timestamp: e.timestamp || 0,
      })),
      canBattle: this.turnNumber > 0,
      chain: this.script.chainSummary(),
      promptPlayer: this.waiting && typeof this.waiting.player === 'number' ? this.waiting.player : 0,
      promptText: this.waiting ? this.waiting.text : '',
      ended: !!this.ended,
      winnerId: typeof this.winnerId === 'number' ? this.winnerId : 0,
      coinsAwarded: this.coinsAwarded || 0,
    };
  }

  serializePlayer(state, isYou) {
    const empty = { instanceId: 0 };
    return {
      userId: typeof state.userId === 'number' ? state.userId : 0,
      username: state.username,
      lifePoints: Math.max(0, state.lp),
      field: {
        monsterZones: state.field.monsterZones.map((c, i) => (c ? this.serializeZoneCard(c, i, isYou) : empty)),
        spellTrapZones: state.field.spellTrapZones.map((c, i) => (c ? this.serializeZoneCard(c, i, isYou) : empty)),
        fieldZone: state.field.fieldZone ? this.serializeZoneCard(state.field.fieldZone, 0, isYou) : null,
        extraMonsterZones: state.field.extraMonsterZones.map((c, i) => (c ? this.serializeZoneCard(c, i, isYou) : empty)),
      },
      // the opponent's hand is hidden; set cards face-down on the field are hidden from the opponent too
      hand: isYou ? state.hand.map((c) => this.serializeCard(c)) : state.hand.map((c) => this.serializeCardHidden(c)),
      graveyard: state.graveyard.map((c) => this.serializeCard(c)),
      banished: state.banished.filter((c) => c.faceUp || isYou).map((c) => this.serializeCard(c)),
      deck: { count: state.deck.length },
      extraDeck: { count: state.extraDeck.length },
      extraCards: isYou ? state.extraDeck.map((c) => this.serializeCard(c)) : [],
      normalSummoned: !!state.hasNormalSummoned,
      isYou,
    };
  }

  serializeZoneCard(card, index, isYou) {
    if (!card.faceUp && !isYou) return { ...this.serializeCardHidden(card), index, faceDown: true, inDefense: !!card.inDefense };
    return { ...this.serializeCard(card), index, faceDown: !card.faceUp };
  }

  serializeCard(card) {
    const owner = card.owner === this.player2Id ? this.player2 : this.player1;
    return {
      hasAttacked: !!owner?.attackedThisTurn?.has(card.instanceId),
      canChangePosition: card.location === CardLocation.MONSTER_ZONE && !owner?.changedPosition?.has(card.instanceId) && card.summonedTurn !== this.turnNumber,
      instanceId: card.instanceId,
      cardId: card.cardId,
      name: card.name || '',
      type: card.type || '',
      frameType: card.frameType || '',
      desc: card.desc || '',
      race: card.race || '',
      attribute: card.attribute || '',
      level: card.level || 0,
      linkRating: card.linkRating || 0,
      linkMarkers: (card.linkMarkers || []).map((m) => ['top-left', 'top', 'top-right', 'left', 'right', 'bottom-left', 'bottom', 'bottom-right'].indexOf(String(m).toLowerCase())).filter((i) => i >= 0),
      pendulumScale: card.pendulumScale ?? 0,
      atk: this.atk(card),
      def: this.def(card),
      attack: this.atk(card),
      defense: this.def(card),
      canActivate: !!this._canActivate?.has(card.instanceId),
      isMonster: !!card.isMonster,
      isSpell: !!card.isSpell,
      isTrap: !!card.isTrap,
      isPendulum: !!card.isPendulum,
      isTuner: !!card.isTuner || String(card.type || '').includes('Tuner'),
      materials: (card.materials || []).filter(Number.isInteger),
      location: card.location || 0,
      locationIndex: card.locationIndex ?? 0,
      faceUp: !!card.faceUp,
      inDefense: !!card.inDefense,
      overlayCount: card.overlayCount || 0,
      counters: (card.counters || []).map(String),
    };
  }

  serializeCardHidden(card) {
    return {
      instanceId: card.instanceId,
      cardId: 0, // Hidden
      name: '???',
      type: card.isMonster ? 'Monster Card' : card.isSpell ? 'Spell Card' : 'Trap Card',
      isMonster: !!card.isMonster,
      isSpell: !!card.isSpell,
      isTrap: !!card.isTrap,
      faceUp: false,
      faceDown: true,
    };
  }
  
  getPlayerState(playerId) {
    if (playerId === this.player1Id) return this.player1;
    if (playerId === this.player2Id) return this.player2;
    return null;
  }

  getOpponentState(playerId) {
    if (playerId === this.player1Id) return this.player2;
    if (playerId === this.player2Id) return this.player1;
    return null;
  }

  // ============================================
  // ACTIVATION / ATTACK / PHASES (scripted effects live in ./scripts/cards)
  // ============================================

  async processActivate(playerState, opponentState, action) {
    const card = this.findCardAnywhere(playerState, action.cardInstanceId);
    if (!card) return { success: false, error: 'Card not found' };
    return this.script.playerActivate(card, playerState.userId, null);
  }

  async processAttack(playerState, opponentState, action) {
    const attacker = this.findCardOnField(playerState, action.attackerId);
    if (!attacker || !attacker.isMonster || !attacker.faceUp) return { success: false, error: 'Invalid attacker' };
    if (this.turnNumber === 0) return { success: false, error: 'You cannot attack on the first turn of the duel' };
    if (attacker.inDefense && !this.script.hasProp(attacker, 'attack_in_defense')) return { success: false, error: 'Cannot attack in defense position' };
    if (playerState.attackedThisTurn.has(attacker.instanceId)) return { success: false, error: 'Already attacked this turn' };
    if (this.script.hasProp(attacker, 'cannot_attack')) return { success: false, error: `${attacker.name} cannot attack` };

    let target = null;
    if (!action.targetId) {
      const blockers = opponentState.field.monsterZones.filter((m) => m !== null);
      // "This card can attack directly" effects ignore the opponent's monsters
      if (blockers.length && !this.script.hasProp(attacker, 'direct_attack')) {
        return { success: false, error: 'Opponent has monsters, must attack them' };
      }
    } else {
      target = this.findCardOnField(opponentState, action.targetId);
      if (!target || !target.isMonster) return { success: false, error: 'Invalid target' };
      if (this.script.hasProp(target, 'cannot_be_attack_target')) return { success: false, error: `${target.name} cannot be attacked` };
    }

    if (this.script.hasProp(attacker, 'attack_twice')) playerState.attackedTwice = (playerState.attackedTwice || new Set());
    if (this.script.hasProp(attacker, 'attack_twice') && !playerState.attackedTwice.has(attacker.instanceId)) playerState.attackedTwice.add(attacker.instanceId);
    else playerState.attackedThisTurn.add(attacker.instanceId);
    this.currentAttack = { attacker, target, player: playerState.userId, negated: false };
    this.script.emit('attack_declared', { cards: [attacker], card: attacker, player: playerState.userId, target });
    await this.script.flush(); // Traps like Mirror Force / Negate Attack respond here

    const attack = this.currentAttack;
    this.currentAttack = null;
    if (this.ended) return { success: true, details: 'Attack interrupted' };
    const attackerGone = attacker.location !== CardLocation.MONSTER_ZONE;
    const targetGone = target && target.location !== CardLocation.MONSTER_ZONE;
    if (attack.negated || attackerGone || targetGone) {
      this.fx('attack_negated', { instanceId: attacker.instanceId });
      return { success: true, details: `${attacker.name}'s attack was stopped` };
    }
    this.fx('attack', { instanceId: attacker.instanceId, cardId: attacker.cardId, name: attacker.name, targetId: target ? target.instanceId : 0, playerId: typeof playerState.userId === 'number' ? playerState.userId : 0 });

    const attackerNoDamage = this.script.hasProp(attacker, 'no_battle_damage');
    if (!target) {
      const damage = this.atk(attacker);
      this.logAction(playerState.username, 'attack', `${attacker.name} attacks directly for ${damage} damage`);
      if (!attackerNoDamage) this.changeLP(opponentState.userId, -damage, { reason: 'battle', by: playerState.userId });
      return { success: true, details: `${attacker.name} attacks directly` };
    }
    if (!target.faceUp) {
      target.faceUp = true; // attacked face-down monsters are flipped
      this.script.emit('flipped', { cards: [target], card: target, player: target.owner, by: attacker });
    }
    const bdata = { cards: [attacker], card: attacker, attacker, target, player: playerState.userId };
    this.script.emit('battle_started', bdata);
    this.script.emit('damage_step', bdata);
    await this.script.flush();
    if (this.ended) return { success: true, details: 'Attack interrupted' };
    if (attacker.location !== CardLocation.MONSTER_ZONE || (target && target.location !== CardLocation.MONSTER_ZONE)) {
      return { success: true, details: `${attacker.name}'s attack was stopped` };
    }
    this.resolveBattle(playerState, opponentState, attacker, target);
    this.script.emit('battle_end', { cards: [attacker], card: attacker, attacker, target, player: playerState.userId });
    return { success: true, details: `${attacker.name} attacks ${target.name}` };
  }

  resolveBattle(playerState, opponentState, attacker, target) {
    const A = this.atk(attacker);
    const kill = (card, by) => {
      const ok = this.destroyCard(card, { reason: 'battle', by: by.owner });
      if (ok) this.script.emit('battle_destroyed', { cards: [card], card, player: card.owner, by });
      return ok;
    };
    // "You take no battle damage from attacks involving this card": neither side takes battle damage
    const noDamage = this.script.hasProp(attacker, 'no_battle_damage') || this.script.hasProp(target, 'no_battle_damage');
    const hurt = (st, n) => { if (noDamage) return; this.changeLP(st.userId, -n, { reason: 'battle', by: this.opponentOf(st.userId) }); };

    if (target.inDefense) {
      const D = this.def(target);
      if (A > D) {
        kill(target, attacker);
        if (this.script.hasProp(attacker, 'piercing')) hurt(opponentState, A - D); // piercing battle damage
        this.logAction(playerState.username, 'battle', `${attacker.name} destroys ${target.name}`);
      }
      else if (A < D) { hurt(playerState, D - A); this.logAction(playerState.username, 'battle', `${attacker.name} attacks ${target.name}, takes ${D - A} damage`); }
      else this.logAction(playerState.username, 'battle', `${attacker.name} battles ${target.name}, no damage`);
    } else {
      const T = this.atk(target);
      if (A > T) { kill(target, attacker); hurt(opponentState, A - T); this.logAction(playerState.username, 'battle', `${attacker.name} destroys ${target.name}, ${A - T} damage`); }
      else if (A < T) { kill(attacker, target); hurt(playerState, T - A); this.logAction(playerState.username, 'battle', `${attacker.name} destroyed by ${target.name}, ${T - A} damage`); }
      else { kill(attacker, target); kill(target, attacker); this.logAction(playerState.username, 'battle', `${attacker.name} and ${target.name} destroy each other`); }
    }
  }

  async processEndPhase(playerState) {
    if (this.currentPhase === Phase.END) await this.discardToHandLimit(playerState, 6);
    this.advancePhase();
    return { success: true, details: 'Ended phase' };
  }

  phaseName(phase) {
    return { [Phase.DRAW]: 'draw', [Phase.STANDBY]: 'standby', [Phase.MAIN_1]: 'main1', [Phase.BATTLE]: 'battle', [Phase.MAIN_2]: 'main2', [Phase.END]: 'end' }[phase];
  }

  // ---- visual events for the duel animation layer ----
  fx(type, data = {}) {
    this.events.push({ type, ...data });
  }

  drainEvents() {
    const out = this.events;
    this.events = [];
    return out;
  }

  // Time is up: apply the hand limit, then pass the turn
  async forceEndTurn() {
    if (this.busy || this.ended) return;
    this.busy = true;
    try {
      this.currentPhase = Phase.END;
      await this.discardToHandLimit(this.getPlayerState(this.currentTurn), 6);
      this.endTurn();
      await this.script.flush();
    } finally {
      this.busy = false;
    }
  }

  advancePhase() {
    const phases = [Phase.MAIN_1, Phase.BATTLE, Phase.MAIN_2, Phase.END];
    const i = phases.indexOf(this.currentPhase);
    if (i === phases.length - 1) {
      this.endTurn();
      return;
    }
    this.currentPhase = phases[i + 1];
    this.script.onPhaseChange();
    this.script.emit('phase_start', { phase: this.phaseName(this.currentPhase), player: this.currentTurn });
    this.fx('phase', { text: this.phaseName(this.currentPhase) });
  }

  endTurn() {
    const ending = this.currentTurn;
    this.script.emit('turn_end', { player: ending });
    this.script.onTurnEnd();
    this.turnNumber++;
    this.turnDeadline = Date.now() + TURN_MS;

    if (this.currentTurn === this.player1Id) {
      this.currentTurn = this.player2Id;
      this.turnPlayer = this.player2;
      this.nonTurnPlayer = this.player1;
    } else {
      this.currentTurn = this.player1Id;
      this.turnPlayer = this.player1;
      this.nonTurnPlayer = this.player2;
      this.turnCount++;
    }

    this.turnPlayer.hasNormalSummoned = false;
    this.turnPlayer.hasSetThisTurn = false;
    this.turnPlayer.attackedThisTurn.clear();
    this.turnPlayer.attackedTwice = new Set();
    this.turnPlayer.changedPosition.clear();

    this.logAction(this.turnPlayer.username, 'turn_start', `Turn ${this.turnNumber + 1} begins`);
    this.script.emit('turn_start', { player: this.currentTurn });
    this.fx('turn', { playerId: 0 });
    if (this.turnPlayer.deck.length === 0) {
      this.endDuel(this.opponentOf(this.currentTurn)); // cannot draw -> loses
      return;
    }
    this.drawCards(this.turnPlayer, 1, { reason: 'rule' });
    this.currentPhase = Phase.MAIN_1;
    this.script.emit('phase_start', { phase: 'standby', player: this.currentTurn });
    this.script.emit('phase_start', { phase: 'main1', player: this.currentTurn });
  }

  getReplayData() {
    return {
      duelId: this.id,
      player1: { id: this.player1Id, name: this.player1Name, lp: this.player1LP },
      player2: { id: this.player2Id, name: this.player2Name, lp: this.player2LP },
      actions: this.actionLog,
      winner: this.winnerId,
      turns: this.turnCount,
    };
  }
}

Object.assign(DuelEngine.prototype, ops);

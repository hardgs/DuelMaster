import { transaction } from '../database/queries.js';
import { setSocialRuntime } from '../social/runtime.js';
import { listFriends } from '../social/service.js';
import { randomUUID } from 'crypto';
import {
  loadProtobuf, decodeClientMessage, ServerMessages, MessageType, ActionType, AIDifficulty, PromptType,
} from './protobuf.js';
import * as queries from '../database/queries.js';
import { getDbInstance } from '../database/init.js';
import { verifyAccessToken } from '../auth/jwt.js';
import { config } from '../config.js';
import { callApi } from './rpc.js';
import { DuelEngine } from '../game/duel.js'; // was never imported before -> every duel threw ReferenceError

const RECONNECT_GRACE_MS = 60_000;
const PROMPT_TIMEOUT_MS = 60_000;
const MAX_AI_ACTIONS_PER_TURN = 60;
// The wire format nests each action's payload (action.summon.cardInstanceId); the engine works with a
// flat action object. Defaults of absent proto3 fields (0 / [] / false) are filled in explicitly.
const ACTION_PAYLOADS = ['summon', 'set', 'activate', 'attack', 'changePos', 'endPhase', 'surrender', 'chain',
  'specialSummon', 'flipSummon', 'xyzSummon', 'synchroSummon', 'linkSummon', 'fusionSummon', 'ritualSummon', 'pendulumSummon', 'pendulumSet'];
function flattenAction(action) {
  const flat = { type: action.type };
  for (const key of ACTION_PAYLOADS) {
    const sub = action[key];
    if (!sub) continue;
    for (const field of Object.keys(sub.$type?.fields || sub)) flat[field] = sub[field];
  }
  if ('toDefense' in flat) flat.inDefense = flat.toDefense;
  return flat;
}

const DIFFICULTY_NAMES = Object.fromEntries(Object.entries(AIDifficulty).map(([k, v]) => [v, k.toLowerCase()]));

function parseCookies(header = '') {
  const out = {};
  for (const part of header.split(';')) {
    const i = part.indexOf('=');
    if (i > 0) out[part.slice(0, i).trim()] = decodeURIComponent(part.slice(i + 1).trim());
  }
  return out;
}

class WebSocketHandler {
  constructor(wss) {
    this.wss = wss;
    this.clients = new Map(); // ws -> client
    this.userSockets = new Map(); // userId -> Set<ws> (multiple tabs/devices supported)
    this.rooms = new Map(); // roomId -> room
    this.duels = new Map(); // duelId -> duel
    this.userDuel = new Map(); // userId -> duel
    this.lobbyClients = new Set();
    this.graceTimers = new Map(); // userId -> timeout

    setSocialRuntime({
      isOnline: (userId) => this.isOnline(userId),
      socketsOf: (userId) => this.socketsOf(userId),
      currentRoomOf: (userId) => this.getClient(userId)?.roomId || null,
      roomInfo: (roomId) => this.roomInfo(roomId),
      notify: (userId, payload) => this.sendTextToUser(userId, payload),
    });

    this.init();
  }

  async init() {
    await loadProtobuf();
    this.setupServer();
    console.log('WebSocket handler initialized');
  }

  // ------------------------------------------------------------------
  // Connection lifecycle
  // ------------------------------------------------------------------

  setupServer() {
    this.wss.on('connection', (ws, req) => {
      ws.isAlive = true;
      ws.msgTimes = [];
      ws.host = req.headers.host || 'localhost';
      ws.secure = req.headers['x-forwarded-proto'] === 'https' || !!req.socket.encrypted;
      ws.on('pong', () => { ws.isAlive = true; });
      // Binary frames = protobuf game protocol; text frames are reserved for server-push JSON events.
      ws.on('message', (data, isBinary) => { if (isBinary) this.handleMessage(ws, data); });
      ws.on('close', () => this.handleDisconnect(ws));
      ws.on('error', (err) => console.error('WS error:', err.message));

      // Browser sessions authenticate with the httpOnly access_token cookie on the handshake.
      // (The client can't read that cookie, so it can never send a token itself.)
      const cookies = parseCookies(req.headers.cookie);
      const decoded = cookies.access_token && verifyAccessToken(cookies.access_token);
      if (decoded) this.authenticate(ws, decoded.userId).catch((e) => console.error('WS auth error:', e));
    });

    this.heartbeat = setInterval(() => {
      for (const ws of this.wss.clients) {
        if (!ws.isAlive) { ws.terminate(); continue; }
        ws.isAlive = false;
        ws.ping();
      }
    }, config.ws.pingInterval);
    this.heartbeat.unref();
    this.wss.on('close', () => clearInterval(this.heartbeat));
  }

  rateLimited(ws) {
    const now = Date.now();
    ws.msgTimes = ws.msgTimes.filter((t) => now - t < 1000);
    ws.msgTimes.push(now);
    return ws.msgTimes.length > config.ws.maxMessagesPerSecond;
  }

  async handleMessage(ws, data) {
    if (this.rateLimited(ws)) {
      if (ws.msgTimes.length > config.ws.maxMessagesPerSecond * 3) ws.close(1008, 'Rate limit');
      return;
    }

    try {
      const message = decodeClientMessage(data);

      if (message.type === MessageType.AUTH) {
        await this.handleAuth(ws, message.auth);
        return;
      }

      const client = this.clients.get(ws);
      if (!client?.authenticated) {
        this.sendError(ws, 'NOT_AUTHENTICATED', 'Authentication required');
        return;
      }

      switch (message.type) {
        case MessageType.RPC: await this.handleRpc(ws, client, message.rpc); break;
        case MessageType.JOIN_LOBBY: this.handleJoinLobby(ws, client); break;
        case MessageType.CREATE_ROOM: this.handleCreateRoom(ws, client, message.createRoom); break;
        case MessageType.JOIN_ROOM: await this.handleJoinRoom(ws, client, message.joinRoom); break;
        case MessageType.LEAVE_ROOM: this.handleLeaveRoom(ws, client); break;
        case MessageType.PLAYER_ACTION: await this.handlePlayerAction(ws, client, message.playerAction); break;
        case MessageType.PROMPT_RESPONSE: this.handlePromptResponse(ws, client, message.promptResponse); break;
        case MessageType.START_AI_DUEL: await this.handleStartAIDuel(ws, client, message.startAiDuel); break;
        case MessageType.SURRENDER: await this.handleSurrender(ws, client); break;
        case MessageType.DECK_LIST: await this.handleDeckList(ws, client); break;
        case MessageType.VALIDATE_DECK: await this.handleValidateDeck(ws, client, message.validateDeck); break;
        case MessageType.SEARCH_CARDS: await this.handleSearchCards(ws, message.searchCards); break;
        case MessageType.GET_CARD: await this.handleGetCard(ws, message.getCard); break;
        case MessageType.PROFILE: await this.handleProfile(ws, client, message.profile); break;
        case MessageType.TITLES: await this.handleTitles(ws, client); break;
        case MessageType.EQUIP_TITLE: await this.handleEquipTitle(ws, client, message.equipTitle); break;
        case MessageType.CREATE_INVITE: await this.handleCreateInvite(ws, client, message.createInvite); break;
        case MessageType.ACCEPT_INVITE: await this.handleAcceptInvite(ws, client, message.acceptInvite); break;
        case MessageType.BUY_ITEM:
          this.send(ws, ServerMessages.buyItem({ success: false, message: 'Use the shop page (REST API) to buy items' }));
          break;
        case MessageType.GIFT_CARD:
          this.send(ws, ServerMessages.giftCard({ success: false, message: 'Use the shop page (REST API) to gift cards' }));
          break;
        case MessageType.PING:
          this.send(ws, ServerMessages.ping({ timestamp: message.ping?.timestamp || Date.now(), serverTime: Date.now() }));
          break;
        default:
          // Deck CRUD / history / replay go through the REST API (the client uses REST for these).
          this.sendError(ws, 'UNSUPPORTED', 'Not supported over WebSocket, use the REST API');
      }
    } catch (error) {
      console.error('Error handling message:', error);
      // never leak internal error text to clients
      this.sendError(ws, 'INTERNAL_ERROR', 'Something went wrong');
    }
  }

  // REST-style requests (decks, shop, profile, history, invites, card search...) over the socket
  async handleRpc(ws, client, rpc) {
    let body = {};
    try { body = rpc.body ? JSON.parse(rpc.body) : {}; } catch { body = null; }
    if (body && (rpc.route === 'level' || rpc.route.startsWith('match:'))) {
      const data = rpc.route === 'level'
        ? { xp: await queries.getXp(body.userId || client.userId) }
        : await this.handleMatch(ws, client, rpc.route === 'match:cancel');
      return this.send(ws, ServerMessages.rpc({ id: rpc.id, status: 200, data: JSON.stringify(data) }));
    }

    const result = body === null
      ? { status: 400, data: { success: false, error: 'Invalid JSON body' } }
      : await callApi({ user: { id: client.userId, username: client.username }, host: ws.host, secure: ws.secure }, rpc.route, body);

    // keep the cached coin balance in sync after shop / reward calls
    if (result.data && typeof result.data.coins === 'number') client.coins = result.data.coins;

    this.send(ws, ServerMessages.rpc({ id: rpc.id, status: result.status, data: JSON.stringify(result.data ?? null) }));
  }

  // ------------------------------------------------------------------
  // Authentication
  // ------------------------------------------------------------------

  async handleAuth(ws, auth) {
    // Already authenticated via cookie on connect -> just (re)confirm. Otherwise accept a token.
    const existing = this.clients.get(ws);
    if (existing?.authenticated && !auth?.token) {
      this.sendAuthOk(ws, existing);
      return;
    }
    const decoded = auth?.token ? verifyAccessToken(auth.token) : null;
    if (!decoded) {
      this.send(ws, ServerMessages.auth({ success: false, message: 'Not authenticated' }));
      return;
    }
    await this.authenticate(ws, decoded.userId);
  }

  async authenticate(ws, userId) {
    const user = await queries.getUserById(userId);
    const auth = await queries.getUserAuthById(userId);
    if (!user || auth?.is_banned) {
      this.send(ws, ServerMessages.auth({ success: false, message: user ? 'Account banned' : 'User not found' }));
      return;
    }

    // Multiple connections per user are allowed (tabs / phone + desktop).
    let sockets = this.userSockets.get(user.id);
    const wasOnline = !!sockets?.size;
    if (!sockets) { sockets = new Set(); this.userSockets.set(user.id, sockets); }
    sockets.add(ws);

    const client = {
      userId: user.id,
      username: user.username,
      avatar_url: user.avatar_url,
      coins: user.coins,
      authenticated: true,
      roomId: null,
    };
    this.clients.set(ws, client);

    // Returning during the reconnect grace period -> resume the duel
    clearTimeout(this.graceTimers.get(user.id));
    this.graceTimers.delete(user.id);

    this.sendAuthOk(ws, client);
    if (!wasOnline) this.socialPresence(user.id, true);

    const duel = this.userDuel.get(user.id);
    if (duel && !duel.ended) {
      this.send(ws, ServerMessages.duelStart(duel.getStateForPlayer(user.id)));
      if (duel.pending?.playerId === user.id) this.pushDuelState(duel);
    }
  }

  sendAuthOk(ws, client) {
    this.send(ws, ServerMessages.auth({
      success: true,
      user: { id: client.userId, username: client.username, coins: client.coins, avatarUrl: client.avatar_url },
    }));
  }

  // ------------------------------------------------------------------
  // Lobby & rooms
  // ------------------------------------------------------------------

  roomPreview(room) {
    return {
      roomId: room.id,
      hostName: room.host?.username || 'Unknown',
      players: room.players.length,
      maxPlayers: room.maxPlayers,
      isRanked: room.ranked,
      hasPassword: !!room.password,
    };
  }

  roomState(room) {
    const toPlayer = (p, i) => ({ userId: p.userId, username: p.username, avatarUrl: p.avatar_url, ready: true, slot: i });
    return {
      roomId: room.id,
      players: room.players.map(toPlayer),
      host: toPlayer(room.host, 0),
      started: room.started,
      ranked: room.ranked,
      maxPlayers: room.maxPlayers,
    };
  }

  openRooms() {
    return [...this.rooms.values()]
      .filter((r) => !r.started && r.players.length < r.maxPlayers)
      .map((r) => this.roomPreview(r));
  }

  onlineUsers(excludeWs = null) {
    const seen = new Set();
    const users = [];
    for (const ws of this.lobbyClients) {
      const c = this.clients.get(ws);
      if (c && ws !== excludeWs && !seen.has(c.userId)) {
        seen.add(c.userId);
        users.push({ id: c.userId, username: c.username, avatarUrl: c.avatar_url, inDuel: !!this.userDuel.get(c.userId) });
      }
    }
    return users;
  }

  // ---- presence: per-user socket map, never a scan over all clients ----
  entriesOf(userId) {
    const entry = this.userSockets?.get?.(userId);
    if (!entry) return [];
    if (entry instanceof Set) return [...entry];
    if (Array.isArray(entry)) return entry;
    return [entry]; // legacy/test single-socket entries
  }

  isOnline(userId) {
    return this.entriesOf(userId).some((ws) => ws?.readyState === 1);
  }

  socketsOf(userId) {
    return this.entriesOf(userId).filter((ws) => ws?.readyState === 1);
  }

  roomInfo(roomId) {
    const room = this.rooms.get(String(roomId || ''));
    if (!room) return { roomId, state: 'gone', locked: false, players: 0, maxPlayers: 0 };
    const state = room.started ? 'started' : room.players.length >= room.maxPlayers ? 'full' : 'open';
    return { roomId: room.id, state, locked: !!room.password, players: room.players.length, maxPlayers: room.maxPlayers };
  }

  sendText(ws, payload) {
    if (ws && ws.readyState === 1) ws.send(JSON.stringify(payload));
  }

  sendTextToUser(userId, payload) {
    for (const ws of this.socketsOf(userId)) this.sendText(ws, payload);
  }

  // Only friends need presence updates — never broadcast to every user.
  async socialPresence(userId, online) {
    try {
      const { friends } = await listFriends(userId);
      for (const f of friends) this.sendTextToUser(f.id, { type: 'presence', userId, online });
    } catch (e) { /* database not ready */ }
  }

  broadcastLobbyState() {
    for (const ws of this.lobbyClients) {
      const c = this.clients.get(ws);
      if (!c) continue;
      this.send(ws, ServerMessages.lobbyUpdate({ onlineUsers: this.onlineUsers(), openRooms: this.openRooms(), yourCoins: c.coins }));
    }
  }

  handleJoinLobby(ws, client) {
    this.lobbyClients.add(ws);
    this.send(ws, ServerMessages.joinLobby({
      success: true,
      state: { onlineUsers: this.onlineUsers(ws), openRooms: this.openRooms(), yourCoins: client.coins },
    }));
    this.broadcastToLobby(
      ServerMessages.userJoined({ id: client.userId, username: client.username, avatarUrl: client.avatar_url, inDuel: false }),
      ws
    );
  }

  handleCreateRoom(ws, client, params) {
    if (client.roomId || this.userDuel.has(client.userId)) {
      this.send(ws, ServerMessages.createRoom({ success: false, message: 'Leave your current room or duel first' }));
      return;
    }
    const room = {
      id: randomUUID().substring(0, 8).toUpperCase(),
      host: client,
      players: [client],
      ranked: !!params?.ranked,
      password: params?.password ? String(params.password).slice(0, 32) : null,
      maxPlayers: 2, // only 1v1 duels are implemented (the client could request any number before)
      started: false,
    };
    this.rooms.set(room.id, room);
    client.roomId = room.id;

    this.send(ws, ServerMessages.createRoom({ success: true, roomId: room.id }));
    this.broadcastLobbyState();
  }

  async handleJoinRoom(ws, client, params) {
    const fail = (message) => this.send(ws, ServerMessages.joinRoom({ success: false, message }));
    // check the deck first: a bad one used to leave a full room that never started
    const mine = await this.loadDeck(client.userId);
    if (mine.error) return fail(mine.error);
    const room = this.rooms.get(String(params?.roomId || '').toUpperCase());

    if (client.roomId || this.userDuel.has(client.userId)) return fail('Leave your current room or duel first');
    if (!room) return fail('Room not found');
    if (room.started) return fail('Duel already started');
    if (room.players.length >= room.maxPlayers) return fail('Room is full');
    if (room.password && room.password !== params.password) return fail('Incorrect password');

    this.addToRoom(room, client);
    this.send(ws, ServerMessages.joinRoom({ success: true, room: this.roomState(room) }));
    await this.afterRoomChange(room);
  }

  addToRoom(room, client) {
    room.players.push(client);
    client.roomId = room.id;
  }

  async afterRoomChange(room) {
    this.broadcastToRoom(room, ServerMessages.roomUpdate(this.roomState(room)));
    this.broadcastLobbyState();
    // 1v1: the duel starts as soon as the second player is in (there was no way to start before)
    if (room.players.length === room.maxPlayers && !room.started) await this.startRoomDuel(room);
  }

  // Quick match: no room list. Pairs the waiting player with the closest XP.
  async handleMatch(ws, client, cancel) {
    this.queue ||= [];
    const drop = () => {
      this.queue = this.queue.filter((q) => q.client.userId !== client.userId
        && this.userSockets.get(q.client.userId)?.has(q.ws) && !q.client.roomId && !this.userDuel.has(q.client.userId));
    };
    if (cancel) { drop(); return { success: true }; }
    const mine = await this.loadDeck(client.userId);
    if (mine.error) return { success: false, error: mine.error };
    const xp = await queries.getXp(client.userId);
    // no await from here until the pair is taken, so two requests can't grab the same player
    drop();
    if (client.roomId || this.userDuel.has(client.userId)) return { success: false, error: 'Leave your current room or duel first' };
    this.queue.sort((a, b) => Math.abs(a.xp - xp) - Math.abs(b.xp - xp));
    const other = this.queue.shift();
    if (!other) {
      this.queue.push({ ws, client, xp });
      return { success: true, waiting: true };
    }
    const room = { id: randomUUID().substring(0, 8).toUpperCase(), host: other.client, players: [other.client, client], ranked: true, password: null, maxPlayers: 2, started: false };
    this.rooms.set(room.id, room);
    other.client.roomId = client.roomId = room.id;
    try {
      await this.startRoomDuel(room);
    } finally {
      if (this.rooms.delete(room.id)) other.client.roomId = client.roomId = null; // it didn't start
    }
    return { success: true };
  }

  handleLeaveRoom(ws, client) {
    if (!client.roomId) return;
    const room = this.rooms.get(client.roomId);
    client.roomId = null;
    if (room && !room.started) {
      room.players = room.players.filter((p) => p !== client);
      if (room.players.length === 0) this.rooms.delete(room.id);
      else {
        if (room.host === client) room.host = room.players[0];
        this.broadcastToRoom(room, ServerMessages.roomUpdate(this.roomState(room)));
      }
    }
    this.send(ws, ServerMessages.leaveRoom({ success: true }));
    this.broadcastLobbyState();
  }

  // ------------------------------------------------------------------
  // Duels
  // ------------------------------------------------------------------

  // Loads the engine-ready deck: the active deck, else the newest deck. Returns { deck } or { error }.
  async loadDeck(userId, deckId = null) {
    let deck = deckId ? await queries.getDeckById(deckId, userId) : await queries.getActiveDeck(userId);
    if (!deck) deck = (await queries.getUserDecks(userId))[0];
    if (!deck) return { error: 'You have no deck. Create one in the Deck Builder first.' };

    const validation = await queries.validateDeck(deck.id, userId);
    if (!validation.valid) return { error: `Deck "${deck.name}" is not valid: ${validation.errors[0]}` };

    const cards = await queries.getDeckCards(deck.id);
    return {
      deck: {
        ...deck,
        // The engine reads deck.cards_json; nothing ever provided it, so every deck was empty.
        cards_json: JSON.stringify(cards.map((c) => ({ card_id: c.card_id, count: c.count, deck_section: c.deck_section }))),
      },
    };
  }

  async startRoomDuel(room) {
    room.started = true;
    const [p1, p2] = room.players;
    const [d1, d2] = await Promise.all([this.loadDeck(p1.userId), this.loadDeck(p2.userId)]);

    const problem = d1.error ? `${p1.username}: ${d1.error}` : d2.error ? `${p2.username}: ${d2.error}` : null;
    if (problem) {
      room.started = false;
      this.broadcastToRoom(room, ServerMessages.error({ code: 0, message: `Cannot start duel - ${problem}` }));
      return;
    }

    const duelId = 'pvp_' + randomUUID().substring(0, 12);
    const duel = new DuelEngine(duelId, p1, p2, d1.deck, false, 'normal', getDbInstance(), d2.deck);
    duel.roomId = room.id;
    await queries.createDuel(duelId, p1.userId, p2.userId, d1.deck.id, d2.deck.id, room.ranked, false, null);

    this.registerDuel(duel);
    this.rooms.delete(room.id);
    for (const p of room.players) p.roomId = null;
    this.broadcastLobbyState();

    for (const p of room.players) {
      this.sendToUser(p.userId, ServerMessages.duelStart(duel.getStateForPlayer(p.userId)));
    }
  }

  registerDuel(duel) {
    this.duels.set(duel.id, duel);
    // effects can ask players questions (targets, optional triggers, chain responses)
    duel.promptFn = (playerId, req) => this.askPlayer(duel, playerId, req);
    duel.notify = () => this.pushDuelState(duel);
    this.armTurnTimer(duel);
    this.userDuel.set(duel.player1Id, duel);
    if (typeof duel.player2Id === 'number') this.userDuel.set(duel.player2Id, duel);
  }

  async handleStartAIDuel(ws, client, params) {
    const reply = (payload) => this.send(ws, ServerMessages.startAIDuel(payload));
    if (this.userDuel.has(client.userId) || client.roomId) return reply({ success: false, error: 'You are already in a duel or room' });

    const loaded = await this.loadDeck(client.userId, params?.deckId || null);
    if (loaded.error) return reply({ success: false, error: loaded.error });

    const duelId = 'ai_' + randomUUID().substring(0, 12);
    const difficulty = DIFFICULTY_NAMES[params?.difficulty] || 'normal';
    const duel = new DuelEngine(duelId, client, null, loaded.deck, true, difficulty, getDbInstance());
    await queries.createDuel(duelId, client.userId, null, loaded.deck.id, null, false, true, difficulty);
    this.registerDuel(duel);

    reply({ success: true, duelId, initialState: duel.getStateForPlayer(client.userId) });
    this.broadcastLobbyState();
  }

  findDuel(client) {
    return this.userDuel.get(client.userId) || null;
  }

  // Hidden events (draws, set cards, tutoring) lose their card identity for the player who must not see them
  maskEvents(events, viewerId) {
    return (events || []).map((e) => (e.hidden && e.playerId !== viewerId ? { ...e, cardId: 0, name: '', text: '' } : e));
  }

  // one server-side timer per turn; when it runs out the turn passes
  armTurnTimer(duel) {
    if (duel.ended) return void clearTimeout(duel.turnTimer);
    if (duel.timedTurn === duel.turnNumber) return;
    duel.timedTurn = duel.turnNumber;
    duel.timedOut = null;
    this.runTurnTimer(duel, duel.turnNumber, Math.max(0, duel.turnDeadline - Date.now()));
  }

  runTurnTimer(duel, turn, delay) {
    clearTimeout(duel.turnTimer);
    duel.turnTimer = setTimeout(async () => {
      if (duel.ended || duel.turnNumber !== turn) return;
      duel.timedOut = duel.currentTurn; // their remaining choices are made automatically
      if (duel.busy) {
        const p = duel.pending;
        if (p?.playerId === duel.currentTurn) p.finish(duel.script.autoAnswer({ ...p.req, player: 'ai', type: p.req.type === 'yes_no' ? 'chain' : p.req.type }));
        return this.runTurnTimer(duel, turn, 500);
      }
      try { await duel.forceEndTurn(); } catch (err) { console.error('turn timer:', err); }
      duel.timedOut = null;
      this.pushDuelState(duel);
      if (duel.ended) return void this.endDuel(duel);
      if (duel.currentTurn === 'ai') this.scheduleAITurn(duel);
    }, delay);
  }

  pushDuelState(duel, { lastAction = null } = {}) {
    this.armTurnTimer(duel);
    const events = duel.drainEvents ? duel.drainEvents() : [];
    for (const playerId of duel.players) {
      const pending = duel.pending && duel.pending.playerId === playerId ? duel.pending : null;
      this.sendToUser(playerId, ServerMessages.duelUpdate({
        state: duel.getStateForPlayer(playerId),
        lastAction,
        prompt: pending ? this.promptMessage(duel, pending.req) : null,
        events: this.maskEvents(events, playerId),
      }));
    }
  }

  // ---- prompts (card effects asking a player to decide) ----------------------------------

  promptMessage(duel, req) {
    const base = { promptId: req.id, message: req.message || '', timeout: PROMPT_TIMEOUT_MS / 1000, source: req.source ? duel.serializeCard(req.source.raw || req.source) : null };
    const cards = (list) => list.map((h) => duel.serializeCard(h.raw || h));
    switch (req.type) {
      case 'select_card':
        return { ...base, type: PromptType.SELECT_CARD, selectCard: { cards: cards(req.cards), minSelect: req.min, maxSelect: req.max, reason: req.message || '' } };
      case 'select_effect':
        return { ...base, type: PromptType.SELECT_EFFECT, selectEffect: { cardInstanceId: req.source?.instanceId || 0, effects: req.options } };
      case 'chain':
        return { ...base, type: PromptType.CHAIN, chainOptions: req.chainOptions.map((o) => ({ cardInstanceId: o.uid, effectIndex: o.effectIndex, description: o.description })) };
      case 'select_position':
        return { ...base, type: PromptType.SELECT_POSITION };
      default:
        return { ...base, type: PromptType.YES_NO };
    }
  }

  askPlayer(duel, playerId, req) {
    return new Promise((resolve) => {
      const finish = (answer) => {
        clearTimeout(duel.pending?.timer);
        duel.pending = null;
        resolve(answer);
      };
      // nobody to answer (left the duel / not connected): decide automatically
      if (duel.ended || duel.timedOut === playerId || !this.userSockets.has(playerId)) return resolve(duel.script.autoAnswer({ ...req, player: 'ai' }));
      duel.pending = {
        playerId, req, finish,
        timer: setTimeout(() => finish(duel.script.autoAnswer({ ...req, player: 'ai', type: req.type === 'yes_no' ? 'chain' : req.type })), PROMPT_TIMEOUT_MS),
      };
      this.pushDuelState(duel);
    });
  }

  handlePromptResponse(ws, client, response) {
    const duel = this.findDuel(client);
    const pending = duel?.pending;
    if (!pending || pending.playerId !== client.userId) return;
    if (response.promptId && response.promptId !== pending.req.id) return; // stale answer
    pending.finish({
      cards: [...(response.selectedCardIds || [])].map(Number),
      yes: !!response.yes,
      index: response.selectedEffectIndex || 0,
      defense: !!response.toDefense,
    });
  }

  async handlePlayerAction(ws, client, action) {
    // type 999 = client resync probe (page reloaded mid-duel): reply with the
    // current state and NO error toast — that is its whole purpose. No duel?
    // stay silent; the client's timeout navigates back to the lobby.
    if (Number(action.type) === 999) {
      const duel0 = this.findDuel(client);
      if (duel0 && !duel0.ended) {
        this.send(ws, ServerMessages.duelUpdate({ state: duel0.getStateForPlayer(client.userId), lastAction: null, prompt: duel0.pending && duel0.pending.playerId === client.userId ? this.promptMessage(duel0, duel0.pending.req) : null, events: [] }));
      }
      return;
    }

    const duel = this.findDuel(client);
    if (!duel || duel.ended) return this.sendError(ws, 'NOT_IN_DUEL', 'You are not in a duel');

    const result = await duel.processAction(client.userId, flattenAction(action));
    if (!result.success) {
      this.sendError(ws, 'INVALID_ACTION', result.error || 'That action is not allowed right now');
      this.send(ws, ServerMessages.duelUpdate({ state: duel.getStateForPlayer(client.userId), lastAction: null, prompt: null }));
      return;
    }

    this.afterDuelAction(duel, result);
  }

  afterDuelAction(duel, result) {
    this.pushDuelState(duel, { lastAction: result.actionLog ? this.toLogEntry(result.actionLog) : null });
    if (duel.ended) return void this.endDuel(duel);
    if (duel.isAI && duel.currentTurn === 'ai') this.scheduleAITurn(duel, 500);
  }

  toLogEntry(e) {
    return {
      turn: e.turn || 0, phase: e.phase || 0, playerName: String(e.player_name ?? e.playerName ?? ''),
      action: String(e.action || ''), details: typeof e.details === 'string' ? e.details : JSON.stringify(e.details ?? ''),
      timestamp: e.timestamp || Date.now(),
    };
  }

  async handleSurrender(ws, client) {
    const duel = this.findDuel(client);
    if (!duel || duel.ended) return;
    duel.surrender(client.userId);
    await this.endDuel(duel);
  }

  scheduleAITurn(duel, delay = config.ai.thinkTime) {
    if (duel.aiTimer || duel.ended) return;
    duel.aiTimer = setTimeout(() => {
      duel.aiTimer = null;
      this.processAITurn(duel);
    }, delay);
  }

  async processAITurn(duel) {
    if (duel.ended || duel.currentTurn !== 'ai' || duel.busy) return;
    duel.aiActions = (duel.aiActions || 0) + 1;

    let result;
    try {
      const action = duel.getAIAction() || { type: ActionType.END_PHASE };
      result = await duel.processAction('ai', action);
      // A rejected move is not retried (see ai.js), so the next tick just picks another
    } catch (err) {
      console.error('AI turn error:', err);
      result = await duel.processAction('ai', { type: ActionType.END_PHASE }).catch(() => null);
    }
    if (duel.aiActions > MAX_AI_ACTIONS_PER_TURN) {
      duel.aiActions = 0;
      await duel.processAction('ai', { type: ActionType.END_PHASE });
    }

    this.pushDuelState(duel, { lastAction: result?.actionLog ? this.toLogEntry(result.actionLog) : null });
    if (duel.ended) return void this.endDuel(duel);
    if (duel.currentTurn === 'ai') this.scheduleAITurn(duel);
    else duel.aiActions = 0;
  }

  async endDuel(duel) {
    if (duel.finalized) return; // surrender + LP/deck-out can both trigger an end
    duel.finalized = true;
    clearTimeout(duel.aiTimer);
    clearTimeout(duel.turnTimer);
    duel.pending?.finish?.(duel.script.autoAnswer({ ...duel.pending.req, player: 'ai' })); // unblock a waiting effect

    const humanWinner = typeof duel.winnerId === 'number' ? duel.winnerId : null;
    const aiWon = duel.isAI && duel.winnerId === 'ai';
    const humans = [...duel.players];

    // Rewards: PvP win/loss per config; AI duels pay a reduced win bonus (AI farming was unbounded before)
    const rewards = new Map();
    for (const id of humans) {
      let coins = humanWinner === null && !aiWon ? config.shop.duelDrawCoins : id === humanWinner ? config.shop.duelWinCoins : config.shop.duelLossCoins;
      if (duel.isAI) coins = id === humanWinner ? Math.floor(config.shop.duelWinCoins / 5) : 0;
      rewards.set(id, coins);
    }
    duel.coinsAwarded = humanWinner ? rewards.get(humanWinner) || 0 : 0;

    try {
      await queries.endDuel(
        duel.id, humanWinner, duel.player1LP, duel.player2LP, duel.turnCount, duel.coinsAwarded,
        JSON.stringify(duel.getReplayData()), aiWon
      );
      await this.saveDuelLogs(duel);
      for (const [id, coins] of rewards) {
        if (coins > 0) await queries.addCoins(id, coins);
        // XP for levels; very short duels give none, so instant surrenders can't be farmed
        if (duel.turnCount >= 3) {
          await queries.addXp(id, duel.isAI ? (id === humanWinner ? 40 : 15) : id === humanWinner ? 100 : humanWinner === null ? 50 : 30);
        }
        await queries.checkTitleUnlocks(id);
        const c = this.getClient(id);
        const user = await queries.getUserById(id);
        if (c && user) c.coins = user.coins;
      }
    } catch (err) {
      console.error('Failed to persist duel result:', err);
    }

    for (const playerId of humans) {
      this.sendToUser(playerId, ServerMessages.duelEnd(duel.getStateForPlayer(playerId)));
    }

    this.duels.delete(duel.id);
    for (const playerId of humans) {
      this.userDuel.delete(playerId);
      for (const ws of this.socketsOf(playerId)) {
        const client = this.clients.get(ws);
        if (client) {
          client.roomId = null;
          if (this.lobbyClients.has(ws)) this.broadcastLobbyState();
        }
      }
    }
  }

  async saveDuelLogs(duel) {
    for (const e of duel.actionLog) {
      const name = e.player_name ?? e.playerName;
      const playerId = name === duel.player2Name && typeof duel.player2Id === 'number' ? duel.player2Id : duel.player1Id;
      await queries.addDuelLog(
        duel.id, e.turn || 0, String(e.phase ?? ''), playerId, String(e.action || ''),
        JSON.stringify({ player: name, details: e.details ?? null })
      );
    }
  }

  // ------------------------------------------------------------------
  // Decks / cards / profile (thin WS wrappers; the pages mostly use REST)
  // ------------------------------------------------------------------

  async handleDeckList(ws, client) {
    const decks = (await queries.getUserDecks(client.userId)).map((d) => ({
      id: d.id, name: d.name, mainCount: d.main_count, extraCount: d.extra_count, sideCount: d.side_count,
    }));
    this.send(ws, ServerMessages.deckList({ decks }));
  }

  async handleValidateDeck(ws, client, params) {
    const r = await queries.validateDeck(params?.deckId, client.userId);
    this.send(ws, ServerMessages.validateDeck({ valid: r.valid, errors: r.errors, warnings: r.warnings }));
  }

  cardData(c) {
    return {
      id: c.id, name: c.name, type: c.type, humanReadableType: c.human_readable_type || '', frameType: c.frame_type || '',
      desc: c.desc || '', race: c.race || '', attribute: c.attribute || '', level: c.level || 0,
      atk: c.atk || 0, def: c.def || 0, archetype: c.archetype || '',
      isMonster: !!c.is_monster, isSpell: !!c.is_spell, isTrap: !!c.is_trap,
      image: { imageUrl: c.image_url || '', imageUrlSmall: c.image_url_small || '', imageUrlCropped: c.image_url_cropped || '' },
    };
  }

  async handleSearchCards(ws, params) {
    const filter = {
      q: params?.query || '', type: params?.types?.[0] || '', attribute: params?.attributes?.[0] || '', race: params?.races?.[0] || '',
      minLevel: params?.minLevel || undefined, maxLevel: params?.maxLevel || undefined,
      minAtk: params?.minAtk || undefined, maxAtk: params?.maxAtk || undefined,
      minDef: params?.minDef || undefined, maxDef: params?.maxDef || undefined,
    };
    const [cards, total] = await Promise.all([
      queries.searchCards({ ...filter, limit: params?.limit || 50, offset: params?.offset || 0 }),
      queries.countSearchCards(filter),
    ]);
    this.send(ws, ServerMessages.searchCards({ cards: cards.map((c) => this.cardData(c)), total }));
  }

  async handleGetCard(ws, params) {
    const card = await queries.getCardById(params?.cardId);
    this.send(ws, ServerMessages.getCard({ card: card ? this.cardData(card) : null }));
  }

  userInfo(user, titles, stats) {
    const t = (x) => ({ id: x.id, name: x.name, description: x.description, iconUrl: x.icon_url || '', rarity: x.rarity });
    return {
      id: user.id, username: user.username, coins: user.coins ?? 0, avatarUrl: user.avatar_url || '',
      titles: titles.map(t), equippedTitle: titles.find((x) => x.equipped) ? t(titles.find((x) => x.equipped)) : null,
      stats: { wins: stats.wins, losses: stats.losses, draws: stats.draws, totalDuels: stats.total_duels },
    };
  }

  async handleProfile(ws, client, params) {
    const id = params?.userId || client.userId;
    const isSelf = id === client.userId;
    const user = isSelf ? await queries.getUserById(id) : await queries.getPublicUserById(id);
    if (!user) return this.send(ws, ServerMessages.profile({ user: null, isSelf }));
    this.send(ws, ServerMessages.profile({
      user: this.userInfo(user, await queries.getUserTitles(id), await queries.getUserStats(id)),
      isSelf,
    }));
  }

  async handleTitles(ws, client) {
    const t = (x) => ({ id: x.id, name: x.name, description: x.description, iconUrl: x.icon_url || '', rarity: x.rarity });
    const owned = await queries.getUserTitles(client.userId);
    this.send(ws, ServerMessages.titles({
      allTitles: (await queries.getAllTitles()).map(t),
      ownedTitles: owned.map(t),
      equipped: owned.find((x) => x.equipped) ? t(owned.find((x) => x.equipped)) : null,
    }));
  }

  async handleEquipTitle(ws, client, params) {
    const owned = await queries.getUserTitles(client.userId);
    if (!owned.some((t) => t.id === params?.titleId)) {
      return this.send(ws, ServerMessages.equipTitle({ success: false, error: 'Title not owned' }));
    }
    await queries.equipTitle(client.userId, params.titleId);
    this.send(ws, ServerMessages.equipTitle({ success: true }));
  }

  // ------------------------------------------------------------------
  // Invites
  // ------------------------------------------------------------------

  async handleCreateInvite(ws, client) {
    this.send(ws, ServerMessages.createInvite({ success: false, error: 'Create invites from the lobby (REST API)' }));
  }

  async handleAcceptInvite(ws, client, params) {
    const fail = (error) => this.send(ws, ServerMessages.acceptInvite({ success: false, error }));
    if (client.roomId || this.userDuel.has(client.userId)) return fail('Leave your current room or duel first');

    const invite = await queries.getInviteByCode(String(params?.inviteCode || '').trim().toUpperCase());
    if (!invite) return fail('Invalid or expired invite');
    if (invite.creator_id === client.userId) return fail('You cannot accept your own invite');

    const creator = this.getClient(invite.creator_id);
    if (!creator) return fail('Invite creator is not online');
    if (creator.roomId || this.userDuel.has(creator.userId)) return fail('Invite creator is busy');

    // Atomic use: expired / exhausted invites are rejected inside the UPDATE
    if (!(await queries.useInvite(invite.code))) return fail('Invite expired or fully used');

    const room = {
      id: randomUUID().substring(0, 8).toUpperCase(),
      host: creator, players: [creator], ranked: false, password: null, maxPlayers: 2, started: false,
    };
    this.rooms.set(room.id, room);
    creator.roomId = room.id;
    this.addToRoom(room, client);

    this.send(ws, ServerMessages.acceptInvite({ success: true, roomId: room.id }));
    this.sendToUser(creator.userId, ServerMessages.joinRoom({ success: true, room: this.roomState(room) }));
    await this.afterRoomChange(room);
  }

  // ------------------------------------------------------------------
  // Utilities
  // ------------------------------------------------------------------

  send(ws, data) {
    if (ws && ws.readyState === 1) ws.send(data);
  }

  sendToUser(userId, data) {
    for (const ws of this.socketsOf(userId)) this.send(ws, data);
  }

  sendError(ws, code, message) {
    this.send(ws, ServerMessages.error({ code: 0, message, details: code }));
  }

  broadcastToRoom(room, data) {
    for (const p of room.players) this.sendToUser(p.userId, data);
  }

  broadcastToLobby(data, excludeWs = null) {
    for (const ws of this.lobbyClients) if (ws !== excludeWs) this.send(ws, data);
  }

  getClient(userId) {
    for (const ws of this.socketsOf(userId)) {
      const c = this.clients.get(ws);
      if (c) return c;
    }
    return null;
  }

  // Removes one socket. Room/lobby/presence cleanup happens only when the last socket of the user closes.
  detachClient(ws) {
    const client = this.clients.get(ws);
    if (!client) return null;

    if (client.roomId) this.handleLeaveRoom(ws, client);
    this.lobbyClients.delete(ws);
    this.clients.delete(ws);
    const set = this.userSockets.get(client.userId);
    if (set) {
      set.delete(ws);
      if (!set.size) this.userSockets.delete(client.userId);
    }
    if (!this.isOnline(client.userId)) {
      this.broadcastToLobby(ServerMessages.userLeft({ id: client.userId, username: client.username }));
      this.socialPresence(client.userId, false);
    }
    return client;
  }

  handleDisconnect(ws) {
    const client = this.detachClient(ws);
    if (!client || this.isOnline(client.userId)) return;

    // Disconnected mid-duel: forfeit only if the last connection doesn't come back within the grace period
    const duel = this.userDuel.get(client.userId);
    if (duel && !duel.ended) {
      this.graceTimers.set(client.userId, setTimeout(() => {
        this.graceTimers.delete(client.userId);
        const d = this.userDuel.get(client.userId);
        if (d && !d.ended) {
          d.surrender(client.userId);
          this.endDuel(d);
        }
      }, RECONNECT_GRACE_MS));
    }
  }
}

export { WebSocketHandler };

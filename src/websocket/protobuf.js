// Protobuf runtime wrapper for Node.js
import protobuf from 'protobufjs';
import { readFileSync } from 'fs';
import { resolve } from 'path';
import { fileURLToPath } from 'url';

const __filename = fileURLToPath(import.meta.url);
const __dirname = resolve(__filename, '..');
const DESCRIPTOR_PATH = resolve(__dirname, '../websocket/protobuf-descriptor.json');

let _root = null;

export async function loadProtobuf() {
  if (_root) return _root;
  
  // Decode int64 fields as plain JS numbers (ids are far below 2^53) instead of Long objects.
  protobuf.util.Long = null;
  protobuf.configure();

  const json = JSON.parse(readFileSync(DESCRIPTOR_PATH, 'utf8'));
  _root = protobuf.Root.fromJSON(json);
  
  return _root;
}

export function getRoot() {
  if (!_root) throw new Error('Protobuf not loaded. Call loadProtobuf() first.');
  return _root;
}

// Message types (matching proto enum)
export const MessageType = {
  // Client -> Server
  AUTH: 0,
  JOIN_LOBBY: 1,
  CREATE_ROOM: 2,
  JOIN_ROOM: 3,
  LEAVE_ROOM: 4,
  PLAYER_ACTION: 5,
  PROMPT_RESPONSE: 6,
  START_AI_DUEL: 7,
  SURRENDER: 8,
  DECK_LIST: 9,
  DECK_DETAIL: 10,
  CREATE_DECK: 11,
  UPDATE_DECK: 12,
  DELETE_DECK: 13,
  VALIDATE_DECK: 14,
  SEARCH_CARDS: 15,
  GET_CARD: 16,
  BUY_ITEM: 17,
  GIFT_CARD: 18,
  PROFILE: 19,
  DUEL_HISTORY: 20,
  DUEL_REPLAY: 21,
  CREATE_INVITE: 22,
  ACCEPT_INVITE: 23,
  TITLES: 24,
  EQUIP_TITLE: 25,
  PING: 26,
  RPC: 27,
  
  // Server -> Client (same values)
  AUTH_RESPONSE: 0,
  JOIN_LOBBY_RESPONSE: 1,
  CREATE_ROOM_RESPONSE: 2,
  JOIN_ROOM_RESPONSE: 3,
  LEAVE_ROOM_RESPONSE: 4,
  ROOM_UPDATE: 5,
  USER_JOINED: 6,
  USER_LEFT: 7,
  DUEL_UPDATE: 8,
  DUEL_START: 9,
  DUEL_END: 10,
  START_AI_DUEL_RESPONSE: 11,
  DECK_LIST_RESPONSE: 12,
  DECK_DETAIL_RESPONSE: 13,
  CREATE_DECK_RESPONSE: 14,
  UPDATE_DECK_RESPONSE: 15,
  DELETE_DECK_RESPONSE: 16,
  VALIDATE_DECK_RESPONSE: 17,
  SEARCH_CARDS_RESPONSE: 18,
  GET_CARD_RESPONSE: 19,
  BUY_ITEM_RESPONSE: 20,
  GIFT_CARD_RESPONSE: 21,
  SHOP_UPDATE: 22,
  PROFILE_RESPONSE: 23,
  DUEL_HISTORY_RESPONSE: 24,
  DUEL_REPLAY_RESPONSE: 25,
  CREATE_INVITE_RESPONSE: 26,
  ACCEPT_INVITE_RESPONSE: 27,
  TITLES_RESPONSE: 28,
  EQUIP_TITLE_RESPONSE: 29,
  ERROR: 30,
  PING_RESPONSE: 31,
  LOBBY_UPDATE: 32,
  RPC_RESPONSE: 33,
};

// Encode client message
export function encodeClientMessage(type, payload = {}) {
  const root = getRoot();
  const ClientMessage = root.lookupType('yugioh.ClientMessage');
  
  const message = ClientMessage.create({ type, ...payload });
  return ClientMessage.encode(message).finish();
}

// Decode server message
export function decodeServerMessage(buffer) {
  const root = getRoot();
  const ServerMessage = root.lookupType('yugioh.ServerMessage');
  return ServerMessage.decode(buffer);
}

// Decode client message (for server)
export function decodeClientMessage(buffer) {
  const root = getRoot();
  const ClientMessage = root.lookupType('yugioh.ClientMessage');
  return ClientMessage.decode(buffer);
}

// Helper to create common messages
export const Messages = {
  // Client -> Server
  auth: (token) => encodeClientMessage(MessageType.AUTH, { auth: { token } }),
  joinLobby: () => encodeClientMessage(MessageType.JOIN_LOBBY, { joinLobby: {} }),
  createRoom: (ranked, password, maxPlayers) => encodeClientMessage(MessageType.CREATE_ROOM, { 
    createRoom: { ranked, password, maxPlayers } 
  }),
  joinRoom: (roomId, password) => encodeClientMessage(MessageType.JOIN_ROOM, { 
    joinRoom: { roomId, password } 
  }),
  leaveRoom: () => encodeClientMessage(MessageType.LEAVE_ROOM, { leaveRoom: {} }),
  playerAction: (action) => encodeClientMessage(MessageType.PLAYER_ACTION, { playerAction: action }),
  promptResponse: (response) => encodeClientMessage(MessageType.PROMPT_RESPONSE, { promptResponse: response }),
  startAIDuel: (deckId, difficulty) => encodeClientMessage(MessageType.START_AI_DUEL, { 
    startAiDuel: { deckId, difficulty } 
  }),
  surrender: () => encodeClientMessage(MessageType.SURRENDER, { surrender: {} }),
  deckList: () => encodeClientMessage(MessageType.DECK_LIST, { deckList: {} }),
  deckDetail: (deckId) => encodeClientMessage(MessageType.DECK_DETAIL, { deckDetail: { deckId } }),
  createDeck: (name) => encodeClientMessage(MessageType.CREATE_DECK, { createDeck: { name } }),
  updateDeck: (deckId, name, mainDeck, extraDeck, sideDeck) => encodeClientMessage(MessageType.UPDATE_DECK, { 
    updateDeck: { deckId, name, mainDeck, extraDeck, sideDeck } 
  }),
  deleteDeck: (deckId) => encodeClientMessage(MessageType.DELETE_DECK, { deleteDeck: { deckId } }),
  validateDeck: (deckId) => encodeClientMessage(MessageType.VALIDATE_DECK, { validateDeck: { deckId } }),
  searchCards: (params) => encodeClientMessage(MessageType.SEARCH_CARDS, { searchCards: params }),
  getCard: (cardId) => encodeClientMessage(MessageType.GET_CARD, { getCard: { cardId } }),
  buyItem: (itemId, quantity) => encodeClientMessage(MessageType.BUY_ITEM, { buyItem: { itemId, quantity } }),
  giftCard: (recipientId, cardId, message) => encodeClientMessage(MessageType.GIFT_CARD, { 
    giftCard: { recipientId, cardId, message } 
  }),
  profile: (userId = 0) => encodeClientMessage(MessageType.PROFILE, { profile: { userId } }),
  duelHistory: (params) => encodeClientMessage(MessageType.DUEL_HISTORY, { duelHistory: params }),
  duelReplay: (duelId) => encodeClientMessage(MessageType.DUEL_REPLAY, { duelReplay: { duelId } }),
  createInvite: (maxUses, expiresHours) => encodeClientMessage(MessageType.CREATE_INVITE, { 
    createInvite: { maxUses, expiresHours } 
  }),
  acceptInvite: (inviteCode) => encodeClientMessage(MessageType.ACCEPT_INVITE, { acceptInvite: { inviteCode } }),
  titles: () => encodeClientMessage(MessageType.TITLES, { titles: {} }),
  equipTitle: (titleId) => encodeClientMessage(MessageType.EQUIP_TITLE, { equipTitle: { titleId } }),
  ping: (timestamp = Date.now()) => encodeClientMessage(MessageType.PING, { ping: { timestamp } }),
  rpc: (id, route, body) => encodeClientMessage(MessageType.RPC, { rpc: { id, route, body: body ? JSON.stringify(body) : '' } }),
};

// Server -> Client message creators
export function createServerMessage(type, payload = {}) {
  const root = getRoot();
  const ServerMessage = root.lookupType('yugioh.ServerMessage');
  
  const message = ServerMessage.create({ type, ...payload });
  return ServerMessage.encode(message).finish();
}

export const ServerMessages = {
  auth: (payload) => createServerMessage(MessageType.AUTH_RESPONSE, { auth: payload }),
  joinLobby: (payload) => createServerMessage(MessageType.JOIN_LOBBY_RESPONSE, { joinLobby: payload }),
  createRoom: (payload) => createServerMessage(MessageType.CREATE_ROOM_RESPONSE, { createRoom: payload }),
  joinRoom: (payload) => createServerMessage(MessageType.JOIN_ROOM_RESPONSE, { joinRoom: payload }),
  leaveRoom: (payload) => createServerMessage(MessageType.LEAVE_ROOM_RESPONSE, { leaveRoom: payload }),
  roomUpdate: (payload) => createServerMessage(MessageType.ROOM_UPDATE, { roomUpdate: payload }),
  userJoined: (payload) => createServerMessage(MessageType.USER_JOINED, { userJoined: payload }),
  userLeft: (payload) => createServerMessage(MessageType.USER_LEFT, { userLeft: payload }),
  duelUpdate: (payload) => createServerMessage(MessageType.DUEL_UPDATE, { duelUpdate: payload }),
  duelStart: (payload) => createServerMessage(MessageType.DUEL_START, { duelStart: payload }),
  duelEnd: (payload) => createServerMessage(MessageType.DUEL_END, { duelEnd: payload }),
  startAIDuel: (payload) => createServerMessage(MessageType.START_AI_DUEL_RESPONSE, { startAiDuel: payload }),
  deckList: (payload) => createServerMessage(MessageType.DECK_LIST_RESPONSE, { deckList: payload }),
  deckDetail: (payload) => createServerMessage(MessageType.DECK_DETAIL_RESPONSE, { deckDetail: payload }),
  createDeck: (payload) => createServerMessage(MessageType.CREATE_DECK_RESPONSE, { createDeck: payload }),
  updateDeck: (payload) => createServerMessage(MessageType.UPDATE_DECK_RESPONSE, { updateDeck: payload }),
  deleteDeck: (payload) => createServerMessage(MessageType.DELETE_DECK_RESPONSE, { deleteDeck: payload }),
  validateDeck: (payload) => createServerMessage(MessageType.VALIDATE_DECK_RESPONSE, { validateDeck: payload }),
  searchCards: (payload) => createServerMessage(MessageType.SEARCH_CARDS_RESPONSE, { searchCards: payload }),
  getCard: (payload) => createServerMessage(MessageType.GET_CARD_RESPONSE, { getCard: payload }),
  buyItem: (payload) => createServerMessage(MessageType.BUY_ITEM_RESPONSE, { buyItem: payload }),
  giftCard: (payload) => createServerMessage(MessageType.GIFT_CARD_RESPONSE, { giftCard: payload }),
  shopUpdate: (payload) => createServerMessage(MessageType.SHOP_UPDATE, { shopUpdate: payload }),
  profile: (payload) => createServerMessage(MessageType.PROFILE_RESPONSE, { profile: payload }),
  duelHistory: (payload) => createServerMessage(MessageType.DUEL_HISTORY_RESPONSE, { duelHistory: payload }),
  duelReplay: (payload) => createServerMessage(MessageType.DUEL_REPLAY_RESPONSE, { duelReplay: payload }),
  createInvite: (payload) => createServerMessage(MessageType.CREATE_INVITE_RESPONSE, { createInvite: payload }),
  acceptInvite: (payload) => createServerMessage(MessageType.ACCEPT_INVITE_RESPONSE, { acceptInvite: payload }),
  titles: (payload) => createServerMessage(MessageType.TITLES_RESPONSE, { titles: payload }),
  equipTitle: (payload) => createServerMessage(MessageType.EQUIP_TITLE_RESPONSE, { equipTitle: payload }),
  error: (payload) => createServerMessage(MessageType.ERROR, { error: payload }),
  ping: (payload) => createServerMessage(MessageType.PING_RESPONSE, { ping: payload }),
  rpc: (payload) => createServerMessage(MessageType.RPC_RESPONSE, { rpc: payload }),
  lobbyUpdate: (payload) => createServerMessage(MessageType.LOBBY_UPDATE, { lobbyUpdate: payload }),
};

// Action types
export const ActionType = {
  SUMMON: 0,
  SET: 1,
  ACTIVATE: 2,
  ATTACK: 3,
  CHANGE_POSITION: 4,
  END_PHASE: 5,
  SURRENDER: 6,
  CHAIN: 7,
  SPECIAL_SUMMON: 8,
  FLIP_SUMMON: 9,
  XYZ_SUMMON: 10,
  SYNCHRO_SUMMON: 11,
  LINK_SUMMON: 12,
  FUSION_SUMMON: 13,
  RITUAL_SUMMON: 14,
  PENDULUM_SUMMON: 15,
};

// number -> name (the engine used ActionType[number], which is always undefined on a plain object)
export const ActionName = Object.fromEntries(Object.entries(ActionType).map(([k, v]) => [v, k]));

export const Phase = {
  DRAW: 0,
  STANDBY: 1,
  MAIN_1: 2,
  BATTLE: 3,
  MAIN_2: 4,
  END: 5,
  DAMAGE_STEP: 6,
  DAMAGE_CALC: 7,
};

export const PromptType = {
  NONE: 0,
  CHAIN: 1,
  SELECT_CARD: 2,
  SELECT_EFFECT: 3,
  SELECT_POSITION: 4,
  YES_NO: 5,
};

export const CardLocation = {
  DECK: 0,
  HAND: 1,
  MONSTER_ZONE: 2,
  SPELL_TRAP_ZONE: 3,
  FIELD_ZONE: 4,
  GRAVEYARD: 5,
  BANISHED: 6,
  EXTRA_DECK: 7,
  EXTRA_MONSTER_ZONE: 8,
};

export const ItemType = {
  CARD: 0,
  PACK: 1,
  COINS: 2,
  TITLE: 3,
  AVATAR: 4,
};

export const AIDifficulty = {
  EASY: 0,
  NORMAL: 1,
  HARD: 2,
  EXPERT: 3,
};
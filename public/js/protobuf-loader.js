// ============================================
// Protobuf Loader (browser)
// Uses the locally served protobufjs build (/vendor/protobuf.min.js) instead of a CDN,
// and the single descriptor served by the backend at /protobuf-descriptor.json.
// ============================================

(function () {
  let _root = null;

  async function loadProtobuf() {
    if (_root) return _root;
    if (!window.protobuf) throw new Error('protobufjs failed to load (/vendor/protobuf.min.js)');

    const response = await fetch('/protobuf-descriptor.json', { cache: 'no-cache' });
    if (!response.ok) throw new Error(`Failed to load protobuf descriptor (${response.status})`);
    _root = window.protobuf.Root.fromJSON(await response.json());
    return _root;
  }

  function getRoot() {
    if (!_root) throw new Error('Protobuf not loaded. Call loadProtobuf() first.');
    return _root;
  }

  // Must stay in sync with MessageType in src/websocket/protobuf.js.
  // Server->client types were missing before, which made every server message unhandled.
  const MessageType = {
    // Client -> Server
    AUTH: 0, JOIN_LOBBY: 1, CREATE_ROOM: 2, JOIN_ROOM: 3, LEAVE_ROOM: 4, PLAYER_ACTION: 5,
    PROMPT_RESPONSE: 6, START_AI_DUEL: 7, SURRENDER: 8, DECK_LIST: 9, DECK_DETAIL: 10,
    CREATE_DECK: 11, UPDATE_DECK: 12, DELETE_DECK: 13, VALIDATE_DECK: 14, SEARCH_CARDS: 15,
    GET_CARD: 16, BUY_ITEM: 17, GIFT_CARD: 18, PROFILE: 19, DUEL_HISTORY: 20, DUEL_REPLAY: 21,
    CREATE_INVITE: 22, ACCEPT_INVITE: 23, TITLES: 24, EQUIP_TITLE: 25, PING: 26, RPC: 27,

    // Server -> Client
    AUTH_RESPONSE: 0, JOIN_LOBBY_RESPONSE: 1, CREATE_ROOM_RESPONSE: 2, JOIN_ROOM_RESPONSE: 3,
    LEAVE_ROOM_RESPONSE: 4, ROOM_UPDATE: 5, USER_JOINED: 6, USER_LEFT: 7, DUEL_UPDATE: 8,
    DUEL_START: 9, DUEL_END: 10, START_AI_DUEL_RESPONSE: 11, DECK_LIST_RESPONSE: 12,
    DECK_DETAIL_RESPONSE: 13, CREATE_DECK_RESPONSE: 14, UPDATE_DECK_RESPONSE: 15,
    DELETE_DECK_RESPONSE: 16, VALIDATE_DECK_RESPONSE: 17, SEARCH_CARDS_RESPONSE: 18,
    GET_CARD_RESPONSE: 19, BUY_ITEM_RESPONSE: 20, GIFT_CARD_RESPONSE: 21, SHOP_UPDATE: 22,
    PROFILE_RESPONSE: 23, DUEL_HISTORY_RESPONSE: 24, DUEL_REPLAY_RESPONSE: 25,
    CREATE_INVITE_RESPONSE: 26, ACCEPT_INVITE_RESPONSE: 27, TITLES_RESPONSE: 28,
    EQUIP_TITLE_RESPONSE: 29, ERROR: 30, PING_RESPONSE: 31, LOBBY_UPDATE: 32, RPC_RESPONSE: 33,
  };

  function createMessage(type, payload) {
    const ClientMessage = getRoot().lookupType('yugioh.ClientMessage');
    const message = ClientMessage.create({ type, ...payload });
    return ClientMessage.encode(message).finish();
  }

  function decodeMessage(buffer) {
    return getRoot().lookupType('yugioh.ServerMessage').decode(buffer);
  }

  const M = MessageType;
  const Messages = {
    // token is optional: the browser authenticates with its httpOnly cookie on the WS handshake
    auth: (token = '') => createMessage(M.AUTH, { auth: { token } }),
    joinLobby: () => createMessage(M.JOIN_LOBBY, { joinLobby: {} }),
    createRoom: (ranked, password, maxPlayers) =>
      createMessage(M.CREATE_ROOM, { createRoom: { ranked, password, maxPlayers } }),
    joinRoom: (roomId, password) => createMessage(M.JOIN_ROOM, { joinRoom: { roomId, password } }),
    leaveRoom: () => createMessage(M.LEAVE_ROOM, { leaveRoom: {} }),
    playerAction: (action) => createMessage(M.PLAYER_ACTION, { playerAction: action }),
    promptResponse: (response) => createMessage(M.PROMPT_RESPONSE, { promptResponse: response }),
    startAIDuel: (deckId, difficulty) =>
      createMessage(M.START_AI_DUEL, { startAiDuel: { deckId, difficulty } }),
    surrender: () => createMessage(M.SURRENDER, { surrender: {} }),
    deckList: () => createMessage(M.DECK_LIST, { deckList: {} }),
    deckDetail: (deckId) => createMessage(M.DECK_DETAIL, { deckDetail: { deckId } }),
    createDeck: (name) => createMessage(M.CREATE_DECK, { createDeck: { name } }),
    updateDeck: (deckId, name, mainDeck, extraDeck, sideDeck) =>
      createMessage(M.UPDATE_DECK, { updateDeck: { deckId, name, mainDeck, extraDeck, sideDeck } }),
    deleteDeck: (deckId) => createMessage(M.DELETE_DECK, { deleteDeck: { deckId } }),
    validateDeck: (deckId) => createMessage(M.VALIDATE_DECK, { validateDeck: { deckId } }),
    searchCards: (params) => createMessage(M.SEARCH_CARDS, { searchCards: params }),
    getCard: (cardId) => createMessage(M.GET_CARD, { getCard: { cardId } }),
    buyItem: (itemId, quantity) => createMessage(M.BUY_ITEM, { buyItem: { itemId, quantity } }),
    giftCard: (recipientId, cardId, message) =>
      createMessage(M.GIFT_CARD, { giftCard: { recipientId, cardId, message } }),
    profile: (userId = 0) => createMessage(M.PROFILE, { profile: { userId } }),
    duelHistory: (params) => createMessage(M.DUEL_HISTORY, { duelHistory: params }),
    duelReplay: (duelId) => createMessage(M.DUEL_REPLAY, { duelReplay: { duelId } }),
    createInvite: (maxUses, expiresHours) =>
      createMessage(M.CREATE_INVITE, { createInvite: { maxUses, expiresHours } }),
    acceptInvite: (inviteCode) => createMessage(M.ACCEPT_INVITE, { acceptInvite: { inviteCode } }),
    titles: () => createMessage(M.TITLES, { titles: {} }),
    equipTitle: (titleId) => createMessage(M.EQUIP_TITLE, { equipTitle: { titleId } }),
    rpc: (id, route, body) => createMessage(M.RPC, { rpc: { id, route, body: body ? JSON.stringify(body) : '' } }),
    ping: (timestamp = Date.now()) => createMessage(M.PING, { ping: { timestamp } }),
  };

  window.Protobuf = {
    loadProtobuf,
    getRoot,
    MessageType,
    MessageTypes: MessageType, // alias: websocket.js historically used MessageTypes
    createMessage,
    decodeMessage,
    Messages,
  };
})();

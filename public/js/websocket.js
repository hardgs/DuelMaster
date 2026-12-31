// ============================================
   // WebSocket Client - Real-time Communication
   // ============================================

console.log('websocket.js module executing...');

class WebSocketClient {
  constructor(app) {
    this.app = app;
    this.ws = null;
    this.reconnectAttempts = 0;
    this.maxReconnectAttempts = 10;
    this.reconnectDelay = 1000;
    this.pingInterval = null;
    this.messageHandlers = new Map();
    this.connected = false;
    this.authenticated = false;
    this.sendQueue = [];
    this._rpcPending = new Map();
    this._rpcId = 0;
    this.manualClose = false;
    this._lastErrorToast = 0;
    this.offline = false; // true after the socket failed: pages switch to the HTTP API
  }
  
  // Opens the socket. Authentication happens on the handshake via the httpOnly access_token cookie,
  // so after a login the socket must be re-opened (it was connected anonymously before).
  // (There used to be two connect() methods; the second silently replaced the first.)
  async connect() {
    await window.Protobuf.loadProtobuf();
    this.manualClose = false;
    if (this.ws && (this.ws.readyState === WebSocket.OPEN || this.ws.readyState === WebSocket.CONNECTING)) {
      return this._connectPromise;
    }

    const protocol = window.location.protocol === 'https:' ? 'wss:' : 'ws:';
    const ws = new WebSocket(`${protocol}//${window.location.host}/ws`);
    ws.binaryType = 'arraybuffer';
    this.ws = ws;

    this._connectPromise = new Promise((resolve, reject) => {
      const timer = setTimeout(() => reject(new Error('Connection timeout')), 10000);
      ws.onopen = () => { clearTimeout(timer); this.onOpen(); resolve(); };
      ws.onerror = (error) => { clearTimeout(timer); this.onError(error); reject(new Error('Connection error')); };
    });
    ws.onmessage = (event) => this.onMessage(event);
    ws.onclose = (event) => this.onClose(event, ws);

    return this._connectPromise;
  }

  // Close and re-open so the (new) cookies are used. Resolves once the server confirms authentication.
  async connectAuthenticated() {
    this.disconnect();
    const authenticated = new Promise((resolve, reject) => {
      const off = this.on(window.Protobuf.MessageType.AUTH_RESPONSE, (msg) => {
        off();
        clearTimeout(timer);
        msg.auth?.success ? resolve(msg.auth.user) : reject(new Error(msg.auth?.message || 'Authentication failed'));
      });
      const timer = setTimeout(() => { off(); reject(new Error('Authentication timeout')); }, 8000);
    });
    await this.connect();
    return authenticated;
  }

  // ---- REST-style requests over the socket ---------------------------------
  // Resolves once this socket is authenticated (login/refresh happens over HTTP, everything else here)
  whenAuthenticated(timeoutMs = 10000) {
    if (this.authenticated) return Promise.resolve();
    return new Promise((resolve, reject) => {
      const timer = setTimeout(() => { off(); reject(new Error('Not connected to the server')); }, timeoutMs);
      const off = this.on(window.Protobuf.MessageType.AUTH_RESPONSE, (msg) => {
        if (msg.auth?.success) { clearTimeout(timer); off(); resolve(); }
      });
      if (!this.ws) this.connect().catch(() => {});
    });
  }

  async rpc(route, body = null) {
    await this.whenAuthenticated();
    this._rpcId = (this._rpcId % 2147483000) + 1;
    const id = this._rpcId;
    return new Promise((resolve, reject) => {
      const timer = setTimeout(() => { this._rpcPending.delete(id); reject(new Error('Request timed out')); }, 20000);
      this._rpcPending.set(id, { resolve, reject, timer });
      this.send(window.Protobuf.Messages.rpc(id, route, body));
    });
  }

  handleRpcResponse(rpc) {
    const pending = this._rpcPending.get(rpc.id);
    if (!pending) return;
    this._rpcPending.delete(rpc.id);
    clearTimeout(pending.timer);
    let data = null;
    try { data = rpc.data ? JSON.parse(rpc.data) : null; } catch (e) { /* leave null */ }
    pending.resolve({ status: rpc.status, data });
  }

  authenticate() {
    // The server already authenticated us from the cookie; this just asks it to confirm.
    this.send(window.Protobuf.Messages.auth());
  }

  onOpen() {
    console.log('WebSocket connected');
    this.connected = true;
    this.reconnectAttempts = 0;
    const wasOffline = this.offline;
    this.offline = false;
    if (wasOffline) this.app.ui?.refreshLiveStatus?.();
    window.dispatchEvent(new CustomEvent('dm-ws-open'));

    clearInterval(this.pingInterval);
    this.pingInterval = setInterval(() => this.ping(), 30000);

    // flush anything queued while we were offline
    const queued = this.sendQueue.splice(0);
    queued.forEach((data) => this.ws.send(data));
  }

  onMessage(event) {
    if (typeof event.data === 'string') { // chat travels as text, the game as binary
      try { window.dispatchEvent(new CustomEvent('dm-chat', { detail: JSON.parse(event.data) })); } catch (e) { /* ignore */ }
      return;
    }
    let data;
    try {
      data = window.Protobuf.decodeMessage(new Uint8Array(event.data));
    } catch (error) {
      console.error('Failed to decode message:', error);
      return;
    }
    // handler errors used to be reported as "decode" failures, which hid the real cause
    try {
      this.handleServerMessage(data);
    } catch (error) {
      console.error(`Error handling server message type ${data.type}:`, error);
    }
  }
  
  handleServerMessage(message) {
    const type = message.type;
    
    // Call registered handlers
    if (this.messageHandlers.has(type)) {
      for (const handler of this.messageHandlers.get(type)) {
        try {
          handler(message);
        } catch (e) {
          console.error('Handler error:', e);
        }
      }
    }
    
    // Handle specific message types
    const MessageType = window.Protobuf.MessageTypes;
    
    switch (type) {
      case MessageType.AUTH_RESPONSE:
        this.handleAuthResponse(message.auth);
        break;
      case MessageType.JOIN_LOBBY_RESPONSE:
        this.app.lobby.handleLobbyState(message.joinLobby.state);
        break;
      case MessageType.ROOM_UPDATE:
        this.app.lobby.handleRoomUpdate(message.roomUpdate);
        break;
      case MessageType.USER_JOINED:
        this.app.lobby.handleUserJoined(message.userJoined);
        break;
      case MessageType.USER_LEFT:
        this.app.lobby.handleUserLeft(message.userLeft);
        break;
      case MessageType.CREATE_ROOM_RESPONSE:
        this.app.lobby.handleCreateRoomResponse(message.createRoom);
        break;
      case MessageType.JOIN_ROOM_RESPONSE:
        this.app.lobby.handleJoinRoomResponse(message.joinRoom);
        break;
      case MessageType.LEAVE_ROOM_RESPONSE:
        this.app.lobby.handleLeaveRoomResponse();
        break;
      case MessageType.DUEL_START:
        this.app.duel.handleDuelStart(message.duelStart);
        break;
      case MessageType.DUEL_UPDATE:
        this.app.duel.handleDuelUpdate(message.duelUpdate);
        break;
      case MessageType.DUEL_END:
        this.app.duel.handleDuelEnd(message.duelEnd);
        break;
      case MessageType.START_AI_DUEL_RESPONSE:
        this.app.duel.handleAIDuelResponse(message.startAiDuel);
        break;
      case MessageType.DECK_LIST_RESPONSE:
        this.app.deckBuilder.handleDeckList(message.deckList);
        break;
      case MessageType.DECK_DETAIL_RESPONSE:
        this.app.deckBuilder.handleDeckDetail(message.deckDetail);
        break;
      case MessageType.CREATE_DECK_RESPONSE:
        this.app.deckBuilder.handleCreateDeckResponse(message.createDeck);
        break;
      case MessageType.UPDATE_DECK_RESPONSE:
        this.app.deckBuilder.handleUpdateDeckResponse(message.updateDeck);
        break;
      case MessageType.DELETE_DECK_RESPONSE:
        this.app.deckBuilder.handleDeleteDeckResponse(message.deleteDeck);
        break;
      case MessageType.VALIDATE_DECK_RESPONSE:
        this.app.deckBuilder.handleValidateDeckResponse(message.validateDeck);
        break;
      case MessageType.SEARCH_CARDS_RESPONSE:
        this.app.cards.handleSearchResponse(message.searchCards);
        break;
      case MessageType.GET_CARD_RESPONSE:
        this.app.cards.handleGetCardResponse(message.getCard);
        break;
      case MessageType.BUY_ITEM_RESPONSE:
        this.app.shop.handleBuyResponse(message.buyItem);
        break;
      case MessageType.GIFT_CARD_RESPONSE:
        this.app.shop.handleGiftResponse(message.giftCard);
        break;
      case MessageType.SHOP_UPDATE:
        this.app.shop.handleShopUpdate(message.shopUpdate);
        break;
      case MessageType.PROFILE_RESPONSE:
        this.app.profile.handleProfileResponse?.(message.profile);
        break;
      case MessageType.DUEL_HISTORY_RESPONSE:
        this.app.history.handleHistoryResponse(message.duelHistory);
        break;
      case MessageType.DUEL_REPLAY_RESPONSE:
        this.app.duel.handleReplayResponse(message.duelReplay);
        break;
      case MessageType.CREATE_INVITE_RESPONSE:
        this.app.lobby.handleCreateInviteResponse(message.createInvite);
        break;
      case MessageType.ACCEPT_INVITE_RESPONSE:
        this.app.lobby.handleAcceptInviteResponse(message.acceptInvite);
        break;
      case MessageType.TITLES_RESPONSE:
        this.app.profile.handleTitlesResponse?.(message.titles);
        break;
      case MessageType.EQUIP_TITLE_RESPONSE:
        this.app.profile.handleEquipTitleResponse?.(message.equipTitle);
        break;
      case MessageType.ERROR:
        this.handleError(message.error);
        break;
      case MessageType.RPC_RESPONSE:
        this.handleRpcResponse(message.rpc);
        break;

      case MessageType.PING_RESPONSE:
        this.handlePong(message.ping);
        break;
      case MessageType.LOBBY_UPDATE:
        this.app.lobby.handleLobbyUpdate(message.lobbyUpdate);
        break;
    }
  }
  
  handleAuthResponse(auth) {
    if (auth.success) {
      const first = !this.authenticated;
      this.authenticated = true;
      // keep local fields (isGuest, remember flag) and take fresh coins/avatar from the server
      this.app.state.setUser({
        ...this.app.state.user,
        id: auth.user.id,
        username: auth.user.username,
        coins: auth.user.coins,
        avatar_url: auth.user.avatarUrl || (this.app.state.user && this.app.state.user.avatar_url),
      });
      this.app.ui.updateUserDisplay(this.app.state.user);
      if (first && this.app.initialized) this.sendJoinLobby(); // re-enter the lobby after a reconnect
    } else {
      // Not logged in (anonymous socket on the login page) is normal - don't wipe state or toast.
      this.authenticated = false;
    }
  }

  handleError(error) {
    console.error('Server error:', error);
    this.app.ui.showToast('error', error.message || 'Server error');
  }

  handlePong(ping) {
    this.app.state.latency = Date.now() - Number(ping.timestamp);
  }

  onClose(event, closedSocket) {
    // ignore close events of sockets we already replaced
    if (closedSocket && closedSocket !== this.ws) return;
    console.log('WebSocket closed:', event.code, event.reason);
    this.connected = false;
    this.authenticated = false;
    clearInterval(this.pingInterval);

    if (event.code === 4000) {
      this.app.ui.showToast('warning', this.app.i18n.t('toast.anotherTab'));
      return; // don't fight the other session for the connection
    }
    if (!this.manualClose) this.scheduleReconnect();
  }

  onError(error) {
    console.error('WebSocket error:', error);
  }

  scheduleReconnect() {
    // One warning per outage: the HTTP API fallback keeps every page working meanwhile.
    if (this.reconnectAttempts === 0 && !this.offline) {
      this.offline = true;
      this.app.ui?.refreshLiveStatus?.();
    }
    if (this.reconnectAttempts >= this.maxReconnectAttempts) return;

    const delay = Math.min(this.reconnectDelay * Math.pow(1.5, this.reconnectAttempts), 30000);
    this.reconnectAttempts++;

    clearTimeout(this._reconnectTimer);
    this._reconnectTimer = setTimeout(async () => {
      if (this.connected || this.manualClose) return;
      try {
        // the 15-minute access cookie may have expired: refresh it before the handshake
        if (this.app.state.user) await this.app.api.tryRefresh();
        await this.connect();
      } catch (e) {
        /* onclose schedules the next attempt */
      }
    }, delay);
  }

  reconnect() {
    if (this.connected || this.manualClose) return;
    this.reconnectAttempts = 0;
    this.connect().catch(() => {});
  }

  disconnect() {
    this.manualClose = true;
    clearInterval(this.pingInterval);
    clearTimeout(this._reconnectTimer);
    if (this.ws) {
      const ws = this.ws;
      this.ws = null; // detach first so onClose of this socket is ignored
      try { ws.close(1000, 'Client disconnect'); } catch (e) { /* already closed */ }
    }
    this.connected = false;
    this.authenticated = false;
  }

  send(data) {
    if (this.ws && this.ws.readyState === WebSocket.OPEN) {
      this.ws.send(data);
    } else {
      // actually queue it (the old code only logged "queued" and dropped the message)
      if (this.sendQueue.length < 50) this.sendQueue.push(data);
    }
  }

  // High-level message methods
  ping() {
    this.send(window.Protobuf.Messages.ping());
  }
  
  // Register handler for a message type
  on(type, handler) {
    if (!this.messageHandlers.has(type)) {
      this.messageHandlers.set(type, new Set());
    }
    this.messageHandlers.get(type).add(handler);
    
    return () => this.off(type, handler);
  }
  
  off(type, handler) {
    if (this.messageHandlers.has(type)) {
      this.messageHandlers.get(type).delete(handler);
    }
  }
  
  // Helper to send player action
  sendPlayerAction(action) {
    this.send(window.Protobuf.Messages.playerAction(action));
  }
  
  sendPromptResponse(response) {
    this.send(window.Protobuf.Messages.promptResponse(response));
  }
  
  sendSurrender() {
    this.send(window.Protobuf.Messages.surrender());
  }
  
  // Deck methods
  sendDeckList() {
    this.send(window.Protobuf.Messages.deckList());
  }
  
  sendDeckDetail(deckId) {
    this.send(window.Protobuf.Messages.deckDetail(deckId));
  }
  
  sendCreateDeck(name) {
    this.send(window.Protobuf.Messages.createDeck(name));
  }
  
  sendUpdateDeck(deckId, name, mainDeck, extraDeck, sideDeck) {
    this.send(window.Protobuf.Messages.updateDeck(deckId, name, mainDeck, extraDeck, sideDeck));
  }
  
  sendDeleteDeck(deckId) {
    this.send(window.Protobuf.Messages.deleteDeck(deckId));
  }
  
  sendValidateDeck(deckId) {
    this.send(window.Protobuf.Messages.validateDeck(deckId));
  }
  
  // Card methods
  sendSearchCards(params) {
    this.send(window.Protobuf.Messages.searchCards(params));
  }
  
  sendGetCard(cardId) {
    this.send(window.Protobuf.Messages.getCard(cardId));
  }
  
  // Shop methods
  sendBuyItem(itemId, quantity) {
    this.send(window.Protobuf.Messages.buyItem(itemId, quantity));
  }
  
  sendGiftCard(recipientId, cardId, message) {
    this.send(window.Protobuf.Messages.giftCard(recipientId, cardId, message));
  }
  
  // Profile methods
  sendProfile(userId = 0) {
    this.send(window.Protobuf.Messages.profile(userId));
  }
  
  sendDuelHistory(params) {
    this.send(window.Protobuf.Messages.duelHistory(params));
  }
  
  sendDuelReplay(duelId) {
    this.send(window.Protobuf.Messages.duelReplay(duelId));
  }
  
  // Invite methods
  sendCreateInvite(maxUses, expiresHours) {
    this.send(window.Protobuf.Messages.createInvite(maxUses, expiresHours));
  }
  
  sendAcceptInvite(inviteCode) {
    this.send(window.Protobuf.Messages.acceptInvite(inviteCode));
  }
  
  // Title methods
  sendTitles() {
    this.send(window.Protobuf.Messages.titles());
  }
  
  sendEquipTitle(titleId) {
    this.send(window.Protobuf.Messages.equipTitle(titleId));
  }
  
  // Lobby methods
  // Async-safe: waits for the protobuf descriptor (cached after the first load)
  // instead of throwing "Protobuf not loaded" when called too early.
  async sendJoinLobby() {
    try {
      await window.Protobuf.loadProtobuf();
      this.send(window.Protobuf.Messages.joinLobby());
    } catch (e) {
      console.warn('joinLobby skipped:', e.message);
    }
  }
  
  sendCreateRoom(ranked, password, maxPlayers) {
    this.send(window.Protobuf.Messages.createRoom(ranked, password, maxPlayers));
  }
  
  sendJoinRoom(roomId, password) {
    this.send(window.Protobuf.Messages.joinRoom(roomId, password));
  }
  
  sendLeaveRoom() {
    this.send(window.Protobuf.Messages.leaveRoom());
  }
  
  // AI Duel
  sendStartAIDuel(deckId, difficulty) {
    this.send(window.Protobuf.Messages.startAIDuel(deckId, difficulty));
  }
}

// Expose to window
window.WebSocketClient = WebSocketClient;
// ============================================
   // Lobby - Main Lobby UI
   // ============================================

console.log('lobby.js module executing...');

class Lobby {
  constructor(app) {
    this.app = app;
    this.rooms = [];
    this.onlineUsers = [];
    this.currentRoomId = null;
    this.inviteCode = null;
  }
  
  async show() {
    const t = (k, prm) => this.app.i18n.t(k, prm);
    const mainContent = document.getElementById('main-content');
    mainContent.innerHTML = this.getLobbyHTML();
    
    this.setupEventListeners();
    // Show the empty states at once; live data fills them when the socket answers
    this.renderRooms();
    this.renderOnlineUsers();
    
    // Join lobby via WebSocket. Protobuf is normally preloaded by app.init(),
    // but await it here too so a slow first load can never throw
    // "Protobuf not loaded" out of a route handler again.
    try { await window.Protobuf.loadProtobuf(); } catch (e) { /* ws.connect reports its own error */ }
    this.app.ws.sendJoinLobby();
  }
  
  getLobbyHTML() {
    return `
      <div class="lobby-page">
        <div class="page-header">
          <h1 class="page-title">${t("lobby.title")}</h1>
          <p class="page-subtitle">${t("lobby.subtitle")}</p>
        </div>
        
        <div class="lobby-layout">
          <!-- Main Content -->
          <div class="lobby-main">
            <!-- Quick Actions -->
            <div class="quick-actions">
              <button class="btn btn-primary btn-lg" id="find-match-btn">
                <i class="fa-solid fa-bolt" aria-hidden="true"></i>
                ${window.DMMatch.t('find')}
              </button>
              <button class="btn btn-primary btn-lg" id="quick-duel-btn">
                <i class="fa-solid fa-robot" aria-hidden="true"></i>
                ${t("lobby.quickDuel")}
              </button>
              <button class="btn btn-secondary btn-lg" id="create-room-btn">
                <i class="fa-solid fa-door-open" aria-hidden="true"></i>
                ${t("lobby.createRoom")}
              </button>
              <button class="btn btn-outline btn-lg" id="create-invite-btn">
                <i class="fa-solid fa-user-plus" aria-hidden="true"></i>
                ${t("lobby.inviteFriend")}
              </button>
            </div>
            
            <!-- Live status note (shown when the WebSocket is blocked) -->
            <div class="live-note" data-live-note hidden>
              <i class="fa-solid fa-wifi" aria-hidden="true"></i>
              <span>${t("lobby.liveOffline")}</span>
            </div>

            <!-- Open Rooms -->
            <div class="rooms-section">
              <div class="section-header">
                <h2>${t("lobby.openRooms")}</h2>
                <button class="btn btn-ghost btn-sm" id="refresh-rooms-btn">${t("lobby.refresh")}</button>
              </div>
              <div class="rooms-grid" id="rooms-grid">
                <!-- Rooms will be rendered here -->
              </div>
            </div>
          </div>
          
          <!-- Sidebar -->
          <aside class="lobby-sidebar">
            <!-- Online Users -->
            <div class="sidebar-section">
              <div class="sidebar-header">
                <h2>${t("lobby.onlinePlayers")}</h2>
                <span class="online-count" id="online-count">0</span>
              </div>
              <div class="online-users" id="online-users">
                <!-- Users will be rendered here -->
              </div>
            </div>
            
            <!-- Current Room (if in one) -->
            <div class="sidebar-section hidden" id="current-room-section">
              <div class="sidebar-header">
                <h2>${t("lobby.currentRoom")}</h2>
                <button class="btn btn-ghost btn-sm" id="leave-room-btn">${t("lobby.leave")}</button>
              </div>
              <div class="room-info" id="room-info">
                <!-- Room details -->
              </div>
              <div class="room-players" id="room-players">
                <!-- Players in room -->
              </div>
              <div class="room-actions">
                <button class="btn btn-primary btn-block" id="ready-btn">${t("lobby.ready")}</button>
                <button class="btn btn-secondary btn-block" id="unready-btn" style="display: none;">${t("lobby.notReady")}</button>
              </div>
            </div>
          </aside>
        </div>
        
        <!-- Create Room Modal -->
        <div class="modal-overlay" id="create-room-modal" style="display: none;">
          <div class="modal">
            <div class="modal-header">
              <h2 class="modal-title">${t("lobby.createRoom")}</h2>
              <button class="modal-close" aria-label="Close"><i class="fa-solid fa-xmark" aria-hidden="true"></i></button>
            </div>
            <div class="modal-body">
              <form id="create-room-form">
                <div class="form-group">
                  <label class="form-check">
                    <input type="checkbox" id="room-ranked" class="form-check-input">
                    <span class="form-check-label">${t("lobby.rankedMatch")}</span>
                  </label>
                </div>
                <div class="form-group">
                  <label for="room-password" class="form-label">${t("lobby.passwordOptional")}</label>
                  <input type="password" id="room-password" class="form-input" placeholder="${t("lobby.roomPasswordPh")}">
                </div>
                <div class="form-group">
                  <label for="room-max-players" class="form-label">${t("lobby.players")}</label>
                  <select id="room-max-players" class="form-select">
                    <option value="2">2 Players (Standard)</option>
                    <option value="4">4 Players (Tag Duel)</option>
                  </select>
                </div>
              </form>
            </div>
            <div class="modal-footer">
              <button class="btn btn-secondary" id="cancel-create-room">${t("common.cancel")}</button>
              <button class="btn btn-primary" id="confirm-create-room">${t("lobby.createRoom")}</button>
            </div>
          </div>
        </div>
        
        <!-- Create Invite Modal -->
        <div class="modal-overlay" id="create-invite-modal" style="display: none;">
          <div class="modal">
            <div class="modal-header">
              <h2 class="modal-title">${t("lobby.inviteFriend")}</h2>
              <button class="modal-close" aria-label="Close"><i class="fa-solid fa-xmark" aria-hidden="true"></i></button>
            </div>
            <div class="modal-body">
              <form id="create-invite-form">
                <div class="form-group">
                  <label for="invite-max-uses" class="form-label">${t("lobby.maxUses")}</label>
                  <select id="invite-max-uses" class="form-select">
                    <option value="1">1 Use</option>
                    <option value="3">3 Uses</option>
                    <option value="5">5 Uses</option>
                    <option value="-1">${t("lobby.unlimited")}</option>
                  </select>
                </div>
                <div class="form-group">
                  <label for="invite-expires" class="form-label">${t("lobby.expiresIn")}</label>
                  <select id="invite-expires" class="form-select">
                    <option value="1">1 Hour</option>
                    <option value="24">24 Hours</option>
                    <option value="168">1 Week</option>
                    <option value="0">${t("lobby.never")}</option>
                  </select>
                </div>
              </form>
            </div>
            <div class="modal-footer">
              <button class="btn btn-secondary" id="cancel-create-invite">${t("common.cancel")}</button>
              <button class="btn btn-primary" id="confirm-create-invite">${t("lobby.createInvite")}</button>
            </div>
          </div>
        </div>
        
        <!-- Invite Result Modal -->
        <div class="modal-overlay" id="invite-result-modal" style="display: none;">
          <div class="modal">
            <div class="modal-header">
              <h2 class="modal-title">${t("lobby.inviteCreated")}</h2>
              <button class="modal-close" aria-label="Close"><i class="fa-solid fa-xmark" aria-hidden="true"></i></button>
            </div>
            <div class="modal-body">
              <div class="invite-result">
                <div class="invite-code-display">
                  <code id="invite-code-display"></code>
                  <button class="btn btn-ghost btn-sm copy-code-btn">${t("common.copy")}</button>
                </div>
                <div class="invite-url-display">
                  <input type="text" id="invite-url-display" readonly class="form-input">
                  <button class="btn btn-ghost btn-sm copy-url-btn">${t("lobby.copyLink")}</button>
                </div>
                <p class="invite-info">Share this code or link with your friend. They can use it to join your room directly.</p>
              </div>
            </div>
            <div class="modal-footer">
              <button class="btn btn-primary" id="close-invite-result">${t("lobby.done")}</button>
            </div>
          </div>
        </div>
        
        <!-- Quick Duel Difficulty Modal -->
        <div class="modal-overlay" id="quick-duel-modal" style="display: none;">
          <div class="modal">
            <div class="modal-header">
              <h2 class="modal-title">${t("lobby.quickDuel")}</h2>
              <button class="modal-close" aria-label="Close"><i class="fa-solid fa-xmark" aria-hidden="true"></i></button>
            </div>
            <div class="modal-body">
              <p>${t("lobby.selectDeckHint")}</p>
              <div class="form-group">
                <label for="quick-duel-deck" class="form-label">${t("lobby.yourDeck")}</label>
                <select id="quick-duel-deck" class="form-select"></select>
              </div>
              <div class="form-group">
                <label for="quick-duel-difficulty" class="form-label">${t("lobby.aiDifficulty")}</label>
                <select id="quick-duel-difficulty" class="form-select">
                  <option value="0">${t("lobby.easy")}</option>
                  <option value="1" selected>${t("lobby.normal")}</option>
                  <option value="2">${t("lobby.hard")}</option>
                  <option value="3">${t("lobby.expert")}</option>
                </select>
              </div>
            </div>
            <div class="modal-footer">
              <button class="btn btn-secondary" id="cancel-quick-duel">${t("common.cancel")}</button>
              <button class="btn btn-primary" id="confirm-quick-duel">${t("lobby.startDuel")}</button>
            </div>
          </div>
        </div>
      </div>
    `;
  }
  
  setupEventListeners() {
    // Quick Duel
    document.getElementById('quick-duel-btn')?.addEventListener('click', () => this.openQuickDuelModal());
    
    // Create Room
    document.getElementById('create-room-btn')?.addEventListener('click', () => this.openCreateRoomModal());
    document.getElementById('cancel-create-room')?.addEventListener('click', () => this.closeCreateRoomModal());
    document.getElementById('confirm-create-room')?.addEventListener('click', () => this.createRoom());
    document.getElementById('create-room-modal')?.querySelector('.modal-close')?.addEventListener('click', () => this.closeCreateRoomModal());
    
    // Create Invite
    document.getElementById('create-invite-btn')?.addEventListener('click', () => this.openCreateInviteModal());
    document.getElementById('cancel-create-invite')?.addEventListener('click', () => this.closeCreateInviteModal());
    document.getElementById('confirm-create-invite')?.addEventListener('click', () => this.createInvite());
    document.getElementById('create-invite-modal')?.querySelector('.modal-close')?.addEventListener('click', () => this.closeCreateInviteModal());
    
    // Invite result
    document.getElementById('close-invite-result')?.addEventListener('click', () => this.closeInviteResultModal());
    document.getElementById('invite-result-modal')?.querySelector('.modal-close')?.addEventListener('click', () => this.closeInviteResultModal());
    document.querySelector('.copy-code-btn')?.addEventListener('click', () => this.copyInviteCode());
    document.querySelector('.copy-url-btn')?.addEventListener('click', () => this.copyInviteUrl());
    
    // Quick Duel
    document.getElementById('cancel-quick-duel')?.addEventListener('click', () => this.closeQuickDuelModal());
    document.getElementById('confirm-quick-duel')?.addEventListener('click', () => this.startQuickDuel());
    document.getElementById('quick-duel-modal')?.querySelector('.modal-close')?.addEventListener('click', () => this.closeQuickDuelModal());
    
    // Leave Room
    document.getElementById('leave-room-btn')?.addEventListener('click', () => this.leaveRoom());
    
    // Ready/Unready
    document.getElementById('ready-btn')?.addEventListener('click', () => this.setReady(true));
    document.getElementById('unready-btn')?.addEventListener('click', () => this.setReady(false));
    
    // Refresh Rooms
    document.getElementById('refresh-rooms-btn')?.addEventListener('click', () => this.app.ws.sendJoinLobby());
  }
  
  handleLobbyState(state) {
    this.rooms = state.openRooms || [];
    this.onlineUsers = state.onlineUsers || [];
    if (state.yourCoins !== undefined && this.app.state.user) {
      this.app.state.user.coins = state.yourCoins;
      this.app.ui.updateUserDisplay(this.app.state.user);
    }
    
    this.renderRooms();
    this.renderOnlineUsers();
  }
  
  handleLobbyUpdate(update) {
    // Handle real-time updates
    if (update.onlineUsers) {
      this.onlineUsers = update.onlineUsers;
      this.renderOnlineUsers();
    }
    if (update.openRooms) {
      this.rooms = update.openRooms;
      this.renderRooms();
    }
    if (update.yourCoins !== undefined && this.app.state.user) {
      this.app.state.user.coins = update.yourCoins;
      this.app.ui.updateUserDisplay(this.app.state.user);
    }
  }
  
  t(key, fallback) {
    const v = this.app.i18n?.t ? this.app.i18n.t(key) : null;
    return v && v !== key ? v : (fallback || key);
  }

  renderRooms() {
    const container = document.getElementById('rooms-grid');
    if (!container) return; // lobby page isn't on screen (e.g. mid-duel)
    const t = (k, fb) => this.t(k, fb);
    
    if (!this.rooms.length) {
      container.innerHTML = `
        <div class="empty-state" style="grid-column: 1 / -1;">
          <i class="fa-solid fa-door-closed empty-state-icon" aria-hidden="true"></i>
          <h3 class="empty-state-title">${t("lobby.noOpenRooms", 'No Open Rooms')}</h3>
          <p class="empty-state-message">${t("lobby.noOpenRoomsHint", 'Create a room or invite a friend to start a duel.')}</p>
        </div>
      `;
      return;
    }
    
    container.innerHTML = [...this.rooms].sort((a, b) => a.hasPassword - b.hasPassword).map(room => `
      <div class="room-card" data-room-id="${room.roomId}">
        <div class="room-header">
          <span class="room-host">${this.escapeHtml(room.hostName)}'s Room</span>
          ${room.isRanked ? '<span class="badge badge-warning">' + this.app.i18n.t('lobby.ranked') + '</span>' : ''}
          ${room.hasPassword ? '<span class="badge badge-info" aria-label="Password"><i class="fa-solid fa-lock" aria-hidden="true"></i></span>' : ''}
        </div>
        <div class="room-meta">
          <span class="room-players">${room.players}/${room.maxPlayers} Players</span>
        </div>
        <button class="btn btn-primary btn-block join-room-btn" data-room-id="${room.roomId}" ${room.players >= room.maxPlayers ? 'disabled' : ''}>
          ${room.players >= room.maxPlayers ? 'Full' : 'Join Room'}
        </button>
      </div>
    `).join('');
    
    container.querySelectorAll('.join-room-btn').forEach(btn => {
      btn.addEventListener('click', () => this.joinRoom(btn.dataset.roomId));
    });
  }
  
  renderOnlineUsers() {
    const container = document.getElementById('online-users');
    const countEl = document.getElementById('online-count');
    if (!container) return;
    const t = (k, fb) => this.t(k, fb);
    
    if (countEl) countEl.textContent = this.onlineUsers.length;
    if (!this.onlineUsers.length) {
      container.innerHTML = `
        <div class="empty-state compact">
          <i class="fa-solid fa-users empty-state-icon" aria-hidden="true"></i>
          <h3 class="empty-state-title">${t("lobby.noOnline", 'No One Online')}</h3>
          <p class="empty-state-message">${t("lobby.noOnlineHint", 'Invite a friend with a code to duel together.')}</p>
        </div>`;
      return;
    }
    
    container.innerHTML = this.onlineUsers.map(user => `
      <div class="online-user" data-user-id="${user.id}">
        <img src="${(user.avatarUrl || user.avatar_url) || '/assets/avatars/default.png?v=2'}" alt="" class="user-avatar-sm">
        <div class="online-user-info">
          <span class="online-user-name">${this.escapeHtml(user.username)}</span>
          <span class="online-user-status">${user.inDuel ? 'In Duel' : 'Available'}</span>
        </div>
        ${!user.inDuel && user.id !== this.app.state.user.id ? `
          <button class="btn btn-ghost btn-sm challenge-btn" data-user-id="${user.id}">${t("lobby.challenge")}</button>
        ` : ''}
      </div>
    `).join('');
    
    container.querySelectorAll('.challenge-btn').forEach(btn => {
      btn.addEventListener('click', () => this.challengeUser(btn.dataset.userId));
    });
  }
  
  handleCreateRoomResponse(response) {
    if (response.success) {
      this.closeCreateRoomModal();
      this.currentRoomId = response.roomId;
      this.showRoomSection();
    } else {
      this.app.ui.showToast('error', response.message || 'Failed to create room');
    }
  }
  
  handleJoinRoomResponse(response) {
    if (response.success) {
      this.currentRoomId = response.room.roomId;
      this.showRoomSection();
      this.renderRoomPlayers(response.room.players);
    } else {
      this.app.ui.showToast('error', response.message || 'Failed to join room');
    }
  }
  
  handleLeaveRoomResponse() {
    this.currentRoomId = null;
    this.hideRoomSection();
  }
  
  handleRoomUpdate(room) {
    if (this.currentRoomId === room.roomId) {
      this.renderRoomPlayers(room.players);
    }
    this.renderRooms(); // Refresh lobby rooms list
  }
  
  handleUserJoined(user) {
    this.onlineUsers = [...this.onlineUsers.filter(u => u.id !== user.id), user];
    this.renderOnlineUsers();
  }
  
  handleUserLeft(user) {
    this.onlineUsers = this.onlineUsers.filter(u => u.id !== user.id);
    this.renderOnlineUsers();
  }
  
  handleCreateInviteResponse(response) {
    if (response.success) {
      this.closeCreateInviteModal();
      this.showInviteResult(response.inviteCode, response.inviteUrl);
    } else {
      this.app.ui.showToast('error', response.error || 'Failed to create invite');
    }
  }
  
  handleAcceptInviteResponse(response) {
    if (response.success) {
      this.currentRoomId = response.roomId;
      this.showRoomSection();
    } else {
      this.app.ui.showToast('error', response.error || 'Failed to accept invite');
    }
  }
  
  async joinRoom(roomId) {
    const room = this.rooms.find(r => r.roomId === roomId);
    if (!room) return;
    
    if (room.hasPassword) {
      const password = await this.app.ui.prompt(this.app.i18n.t('auth.password'), '');
      if (password === null) return; // User cancelled
      this.app.ws.sendJoinRoom(roomId, password);
    } else {
      this.app.ws.sendJoinRoom(roomId, '');
    }
  }
  
  leaveRoom() {
    this.app.ws.sendLeaveRoom();
    this.currentRoomId = null;
    this.hideRoomSection();
  }
  
  setReady(ready) {
    // Implementation would send ready state to server
    document.getElementById('ready-btn').style.display = ready ? 'none' : 'block';
    document.getElementById('unready-btn').style.display = ready ? 'block' : 'none';
  }
  
  async challengeUser(userId) {
    // Create invite and send to user
    try {
      const result = await this.app.api.createInvite(1, 24);
      if (result.success) {
        this.app.ui.showToast('success', `Invite sent! Code: ${result.invite_code}`);
      }
    } catch (error) {
      this.app.ui.showToast('error', this.app.i18n.t('lobby.challengeFailed'));
    }
  }
  
  showRoomSection() {
    document.getElementById('current-room-section').classList.remove('hidden');
    document.getElementById('deck-list-sidebar')?.classList.add('collapsed');
  }
  
  hideRoomSection() {
    document.getElementById('current-room-section').classList.add('hidden');
    document.getElementById('deck-list-sidebar')?.classList.remove('collapsed');
  }
  
  renderRoomPlayers(players) {
    const container = document.getElementById('room-players');
    
    container.innerHTML = players.map(player => `
      <div class="room-player ${player.userId === this.app.state.user.id ? 'you' : ''}">
        <img src="${(player.avatarUrl || player.avatar_url) || '/assets/avatars/default.png?v=2'}" alt="" class="user-avatar-sm">
        <div class="room-player-info">
          <span class="room-player-name">${this.escapeHtml(player.username)}${player.userId === this.app.state.user.id ? ' (You)' : ''}</span>
          <span class="room-player-deck">${player.deck ? player.deck.name : 'No Deck'}</span>
        </div>
        <span class="room-player-status ${player.ready ? 'ready' : 'not-ready'}">
          ${player.ready ? '<i class="fa-solid fa-check" aria-hidden="true"></i> Ready' : '<i class="fa-solid fa-xmark" aria-hidden="true"></i> Not Ready'}
        </span>
      </div>
    `).join('');
  }
  
  // Modal handlers
  openCreateRoomModal() {
    document.getElementById('create-room-modal').style.display = 'flex';
  }
  
  closeCreateRoomModal() {
    document.getElementById('create-room-modal').style.display = 'none';
    document.getElementById('create-room-form').reset();
  }
  
  async createRoom() {
    const ranked = document.getElementById('room-ranked').checked;
    const password = document.getElementById('room-password').value;
    const maxPlayers = parseInt(document.getElementById('room-max-players').value);
    
    this.app.ws.sendCreateRoom(ranked, password, maxPlayers);
  }
  
  openCreateInviteModal() {
    document.getElementById('create-invite-modal').style.display = 'flex';
  }
  
  closeCreateInviteModal() {
    document.getElementById('create-invite-modal').style.display = 'none';
    document.getElementById('create-invite-form').reset();
  }
  
  async createInvite() {
    const maxUses = parseInt(document.getElementById('invite-max-uses').value);
    const expiresHours = parseInt(document.getElementById('invite-expires').value);
    
    try {
      const result = await this.app.api.createInvite(maxUses || 1, expiresHours || 24);
      if (result.success) {
        this.closeCreateInviteModal();
        this.showInviteResult(result.invite_code, result.invite_url);
      }
    } catch (e) {
      this.app.ui.showToast('error', e.message || 'Failed to create invite');
    }
  }
  
  showInviteResult(code, url) {
    document.getElementById('invite-code-display').textContent = code;
    document.getElementById('invite-url-display').value = url;
    document.getElementById('invite-result-modal').style.display = 'flex';
  }
  
  closeInviteResultModal() {
    document.getElementById('invite-result-modal').style.display = 'none';
  }
  
  copyInviteCode() {
    const code = document.getElementById('invite-code-display').textContent;
    navigator.clipboard.writeText(code);
    this.app.ui.showToast('success', this.app.i18n.t('lobby.inviteCopied'));
  }
  
  copyInviteUrl() {
    const url = document.getElementById('invite-url-display').value;
    navigator.clipboard.writeText(url);
    this.app.ui.showToast('success', this.app.i18n.t('lobby.linkCopied'));
  }
  
  openQuickDuelModal() {
    // Load user's decks
    this.loadDecksForQuickDuel();
    document.getElementById('quick-duel-modal').style.display = 'flex';
  }
  
  closeQuickDuelModal() {
    document.getElementById('quick-duel-modal').style.display = 'none';
  }
  
  async loadDecksForQuickDuel() {
    try {
      const result = await this.app.api.getDecks();
      if (result.success) {
        const select = document.getElementById('quick-duel-deck');
        select.innerHTML = result.decks.map(deck => `
          <option value="${deck.id}">${this.escapeHtml(deck.name)} (${deck.main_count}/60)</option>
        `).join('');
      }
    } catch (error) {
      console.error('Load decks error:', error);
    }
  }
  
  async startQuickDuel() {
    const deckId = parseInt(document.getElementById('quick-duel-deck').value);
    const difficulty = parseInt(document.getElementById('quick-duel-difficulty').value);
    
    if (!deckId) {
      this.app.ui.showToast('error', this.app.i18n.t('lobby.selectDeckFirst'));
      return;
    }
    
    this.closeQuickDuelModal();
    this.app.ws.sendStartAIDuel(deckId, difficulty);
  }
  
  handleInvite(code) {
    this.inviteCode = code;
    this.app.ws.sendAcceptInvite(code);
  }
  
  handleAIDuelResponse(response) {
    if (response.success) {
      // Navigate to duel
      this.app.router.navigate('#duel/' + response.duelId);
    } else {
      this.app.ui.showToast('error', response.error || 'Failed to start AI duel');
    }
  }
  
  escapeHtml(text) {
    if (!text) return '';
    const div = document.createElement('div');
    div.textContent = text;
    return div.innerHTML;
  }
}

// Expose to window
window.Lobby = Lobby;
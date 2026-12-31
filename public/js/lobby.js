// ============================================
// Lobby — Game & Social hub
// PLAY: start a duel fast (match, AI, room, invite code, open rooms)
// SOCIAL: friends, requests, conversations, direct messages, room invites
// ============================================

class Lobby {
  constructor(app) {
    this.app = app;
    this.rooms = [];
    this.onlineUsers = [];
    this.currentRoomId = null;
    this.currentRoom = null;
    this.inviteCode = null;
    this.tab = 'play';
    this._unsub = null;
    this._delegated = null;
  }

  t(key, fallback, params) {
    const v = this.app.i18n?.t ? this.app.i18n.t(key, params) : null;
    return v && v !== key ? v : (fallback || key);
  }

  async show() {
    // clean any previous lobby-bound listeners/views
    this.teardown();
    this.tab = 'play';
    this.currentRoom = null;
    document.getElementById('main-content').innerHTML = this.getLobbyHTML();
    this.setupEventListeners();
    this.renderRooms();
    this.renderOnlineUsers();
    this.renderCurrentRoom();
    this.switchTab('play', { silent: true });
    try { await window.Protobuf.loadProtobuf(); } catch (e) { /* socket fallback handles it */ }
    this.app.ws.sendJoinLobby();
    const loadInvites = this.loadInvites();
    if (this.app.social) {
      this._unsub = this.app.social.subscribe((type) => {
        if (type === 'change') this.renderSocialTabBadge();
      });
      this.app.social.refresh();
      this.renderSocialTabBadge();
    }
    await loadInvites;
  }

  teardown() {
    this._unsub?.(); this._unsub = null;
    const page = document.querySelector('.lobby-page');
    if (page && this._delegated) page.removeEventListener('click', this._delegated);
    this._delegated = null;
    this.app.chat?.closeMobileChat?.();
  }

  getLobbyHTML() {
    const t = (k, fb, p) => this.t(k, fb, p);
    return `
      <div class="lobby-page">
        <div class="page-header lobby-head">
          <div>
            <h1 class="page-title">${t('lobby.title', 'Duel Lobby')}</h1>
            <p class="page-subtitle">${t('lobby.subtitle', 'Find opponents and start dueling')}</p>
          </div>
          <div class="lobby-tabs" role="tablist" aria-label="${t('lobby.title', 'Duel Lobby')}">
            <button type="button" class="lobby-tab active" role="tab" aria-selected="true" data-lobby-tab="play" id="lobby-tab-play">
              <i class="fa-solid fa-gamepad" aria-hidden="true"></i> ${t('lobby.play', 'Play')}
            </button>
            <button type="button" class="lobby-tab" role="tab" aria-selected="false" data-lobby-tab="social" id="lobby-tab-social">
              <i class="fa-solid fa-users" aria-hidden="true"></i> ${t('lobby.social', 'Social')}
              <span class="lobby-tab-badge" id="social-tab-badge" hidden>0</span>
            </button>
          </div>
        </div>

        <div class="lobby-pane" data-pane="play" role="tabpanel" aria-labelledby="lobby-tab-play">
          <div class="lobby-layout">
            <div class="lobby-main">
              <section class="lobby-quick" aria-label="${t('lobby.play', 'Play')}">
                <div class="quick-actions">
                  <button type="button" class="btn btn-primary btn-lg" id="find-match-btn">
                    <i class="fa-solid fa-bolt" aria-hidden="true"></i>
                    ${window.DMMatch.t('find')}
                  </button>
                  <button type="button" class="btn btn-primary btn-lg" id="quick-duel-btn">
                    <i class="fa-solid fa-robot" aria-hidden="true"></i>
                    ${t('lobby.quickDuel', 'Quick Duel vs AI')}
                  </button>
                  <button type="button" class="btn btn-secondary btn-lg" id="create-room-btn">
                    <i class="fa-solid fa-door-open" aria-hidden="true"></i>
                    ${t('lobby.createRoom', 'Create Room')}
                  </button>
                  <button type="button" class="btn btn-outline btn-lg" id="create-invite-btn">
                    <i class="fa-solid fa-envelope-open-text" aria-hidden="true"></i>
                    ${t('lobby.createInvite', 'Create Invite')}
                  </button>
                </div>

                <form class="join-code-form" id="join-code-form">
                  <label for="join-code-input" class="sr-only">${t('lobby.enterInviteCode', 'Enter invite code')}</label>
                  <i class="fa-solid fa-key" aria-hidden="true"></i>
                  <input type="text" id="join-code-input" class="form-input" maxlength="12" autocomplete="off"
                    placeholder="${t('lobby.enterInviteCode', 'Enter invite code')}">
                  <button type="submit" class="btn btn-secondary" id="join-code-btn">
                    <i class="fa-solid fa-right-to-bracket" aria-hidden="true"></i>
                    ${t('lobby.joinCode', 'Join')}
                  </button>
                </form>

                <div class="lobby-invites" id="lobby-invites" hidden></div>

                <div class="live-note" data-live-note hidden>
                  <i class="fa-solid fa-wifi" aria-hidden="true"></i>
                  <span>${t('lobby.liveOffline', 'Live PvP is offline. AI duels and the rest of the app still work.')}</span>
                </div>
              </section>

              <section class="rooms-section">
                <div class="section-header">
                  <h2><i class="fa-solid fa-door-open" aria-hidden="true"></i> ${t('lobby.openRooms', 'Open Rooms')}</h2>
                  <button type="button" class="btn btn-ghost btn-sm" id="refresh-rooms-btn">
                    <i class="fa-solid fa-rotate" aria-hidden="true"></i> ${t('lobby.refresh', 'Refresh')}
                  </button>
                </div>
                <div class="rooms-grid" id="rooms-grid"></div>
              </section>
            </div>

            <aside class="lobby-sidebar">
              <section class="sidebar-section current-room-panel hidden" id="current-room-section">
                <div class="sidebar-header">
                  <h2><i class="fa-solid fa-flag" aria-hidden="true"></i> ${t('lobby.currentRoom', 'Current Room')}</h2>
                  <button type="button" class="btn btn-ghost btn-sm" id="leave-room-btn">${t('lobby.leave', 'Leave')}</button>
                </div>
                <div class="room-info" id="room-info"></div>
                <div class="room-players" id="room-players"></div>
                <div class="room-actions">
                  <button type="button" class="btn btn-primary btn-block" id="ready-btn">${t('lobby.ready', 'Ready')}</button>
                  <button type="button" class="btn btn-secondary btn-block" id="unready-btn" style="display:none;">${t('lobby.notReady', 'Not Ready')}</button>
                </div>
              </section>

              <section class="sidebar-section online-panel">
                <div class="sidebar-header">
                  <h2><i class="fa-solid fa-circle-nodes" aria-hidden="true"></i> ${t('lobby.onlinePlayers', 'Online Players')}</h2>
                  <span class="online-count" id="online-count">0</span>
                </div>
                <div class="online-users" id="online-users"></div>
              </section>
            </aside>
          </div>
        </div>

        <div class="lobby-pane" data-pane="social" role="tabpanel" aria-labelledby="lobby-tab-social" hidden>
          <div class="social-root" id="social-root"></div>
        </div>

        ${this.modalsHTML()}
      </div>`;
  }

  modalsHTML() {
    const t = (k, fb) => this.t(k, fb);
    return `
      <div class="modal-overlay" id="create-room-modal" style="display:none;">
        <div class="modal" role="dialog" aria-modal="true" aria-labelledby="create-room-title">
          <div class="modal-header">
            <h2 class="modal-title" id="create-room-title">${t('lobby.createRoom', 'Create Room')}</h2>
            <button type="button" class="modal-close" aria-label="${t('common.close', 'Close')}"><i class="fa-solid fa-xmark" aria-hidden="true"></i></button>
          </div>
          <div class="modal-body">
            <form id="create-room-form">
              <div class="form-group">
                <label class="form-check">
                  <input type="checkbox" id="room-ranked" class="form-check-input">
                  <span class="form-check-label">${t('lobby.rankedMatch', 'Ranked Match')}</span>
                </label>
              </div>
              <div class="form-group">
                <label for="room-password" class="form-label">${t('lobby.passwordOptional', 'Password (optional)')}</label>
                <input type="password" id="room-password" class="form-input" placeholder="${t('lobby.roomPasswordPh', 'Leave empty for public room')}" maxlength="32">
              </div>
              <div class="form-group">
                <label for="room-max-players" class="form-label">${t('lobby.players', 'Players')}</label>
                <select id="room-max-players" class="form-select">
                  <option value="2">${t('lobby.players', 'Players')}: 2 (1 vs 1)</option>
                </select>
              </div>
            </form>
          </div>
          <div class="modal-footer">
            <button type="button" class="btn btn-secondary" id="cancel-create-room">${t('common.cancel', 'Cancel')}</button>
            <button type="button" class="btn btn-primary" id="confirm-create-room">${t('lobby.createRoom', 'Create Room')}</button>
          </div>
        </div>
      </div>

      <div class="modal-overlay" id="create-invite-modal" style="display:none;">
        <div class="modal" role="dialog" aria-modal="true">
          <div class="modal-header">
            <h2 class="modal-title">${t('lobby.createInvite', 'Create Invite')}</h2>
            <button type="button" class="modal-close" aria-label="${t('common.close', 'Close')}"><i class="fa-solid fa-xmark" aria-hidden="true"></i></button>
          </div>
          <div class="modal-body">
            <form id="create-invite-form">
              <div class="form-group">
                <label for="invite-max-uses" class="form-label">${t('lobby.maxUses', 'Max Uses')}</label>
                <select id="invite-max-uses" class="form-select">
                  <option value="1">1</option><option value="3">3</option><option value="5">5</option>
                  <option value="-1">${t('lobby.unlimited', 'Unlimited')}</option>
                </select>
              </div>
              <div class="form-group">
                <label for="invite-expires" class="form-label">${t('lobby.expiresIn', 'Expires In')}</label>
                <select id="invite-expires" class="form-select">
                  <option value="1">1h</option><option value="24">24h</option><option value="168">7d</option>
                  <option value="0">${t('lobby.never', 'Never')}</option>
                </select>
              </div>
            </form>
          </div>
          <div class="modal-footer">
            <button type="button" class="btn btn-secondary" id="cancel-create-invite">${t('common.cancel', 'Cancel')}</button>
            <button type="button" class="btn btn-primary" id="confirm-create-invite">${t('lobby.createInvite', 'Create Invite')}</button>
          </div>
        </div>
      </div>

      <div class="modal-overlay" id="invite-result-modal" style="display:none;">
        <div class="modal" role="dialog" aria-modal="true">
          <div class="modal-header">
            <h2 class="modal-title">${t('lobby.inviteCreated', 'Invite Created')}</h2>
            <button type="button" class="modal-close" aria-label="${t('common.close', 'Close')}"><i class="fa-solid fa-xmark" aria-hidden="true"></i></button>
          </div>
          <div class="modal-body">
            <div class="invite-result">
              <div class="invite-code-display">
                <code id="invite-code-display"></code>
                <button type="button" class="btn btn-ghost btn-sm copy-code-btn">${t('common.copy', 'Copy')}</button>
              </div>
              <div class="invite-url-display">
                <input type="text" id="invite-url-display" readonly class="form-input">
                <button type="button" class="btn btn-ghost btn-sm copy-url-btn">${t('lobby.copyLink', 'Copy Link')}</button>
              </div>
              <p class="invite-info">${t('lobby.inviteInfo', 'Share this code or link with a friend. They can use it to join your room.')}</p>
            </div>
          </div>
          <div class="modal-footer">
            <button type="button" class="btn btn-primary" id="close-invite-result">${t('lobby.done', 'Done')}</button>
          </div>
        </div>
      </div>

      <div class="modal-overlay" id="quick-duel-modal" style="display:none;">
        <div class="modal" role="dialog" aria-modal="true">
          <div class="modal-header">
            <h2 class="modal-title">${t('lobby.quickDuel', 'Quick Duel vs AI')}</h2>
            <button type="button" class="modal-close" aria-label="${t('common.close', 'Close')}"><i class="fa-solid fa-xmark" aria-hidden="true"></i></button>
          </div>
          <div class="modal-body">
            <p>${t('lobby.selectDeckHint', 'Select your deck and AI difficulty:')}</p>
            <div class="form-group">
              <label for="quick-duel-deck" class="form-label">${t('lobby.yourDeck', 'Your Deck')}</label>
              <select id="quick-duel-deck" class="form-select"></select>
            </div>
            <div class="form-group">
              <label for="quick-duel-difficulty" class="form-label">${t('lobby.aiDifficulty', 'AI Difficulty')}</label>
              <select id="quick-duel-difficulty" class="form-select">
                <option value="0">${t('lobby.easy', 'Easy')}</option>
                <option value="1" selected>${t('lobby.normal', 'Normal')}</option>
                <option value="2">${t('lobby.hard', 'Hard')}</option>
                <option value="3">${t('lobby.expert', 'Expert')}</option>
              </select>
            </div>
          </div>
          <div class="modal-footer">
            <button type="button" class="btn btn-secondary" id="cancel-quick-duel">${t('common.cancel', 'Cancel')}</button>
            <button type="button" class="btn btn-primary" id="confirm-quick-duel">${t('lobby.startDuel', 'Start Duel')}</button>
          </div>
        </div>
      </div>`;
  }

  setupEventListeners() {
    const page = document.querySelector('.lobby-page');
    if (!page) return;
    this._delegated = (e) => this.onPageClick(e);
    page.addEventListener('click', this._delegated);

    document.getElementById('quick-duel-btn')?.addEventListener('click', () => this.openQuickDuelModal());
    document.getElementById('create-room-btn')?.addEventListener('click', () => this.openCreateRoomModal());
    document.getElementById('create-invite-btn')?.addEventListener('click', () => this.openCreateInviteModal());
    document.getElementById('refresh-rooms-btn')?.addEventListener('click', () => this.app.ws.sendJoinLobby());
    document.getElementById('cancel-create-room')?.addEventListener('click', () => this.closeModal('create-room-modal'));
    document.getElementById('confirm-create-room')?.addEventListener('click', () => this.createRoom());
    document.getElementById('cancel-create-invite')?.addEventListener('click', () => this.closeModal('create-invite-modal'));
    document.getElementById('confirm-create-invite')?.addEventListener('click', () => this.createInvite());
    document.getElementById('close-invite-result')?.addEventListener('click', () => this.closeModal('invite-result-modal'));
    document.getElementById('cancel-quick-duel')?.addEventListener('click', () => this.closeModal('quick-duel-modal'));
    document.getElementById('confirm-quick-duel')?.addEventListener('click', () => this.startQuickDuel());
    document.getElementById('leave-room-btn')?.addEventListener('click', () => this.leaveRoom());
    document.getElementById('ready-btn')?.addEventListener('click', () => this.setReady(true));
    document.getElementById('unready-btn')?.addEventListener('click', () => this.setReady(false));

    document.getElementById('join-code-form')?.addEventListener('submit', (e) => {
      e.preventDefault();
      const input = document.getElementById('join-code-input');
      const code = (input?.value || '').trim().toUpperCase();
      if (!code) { input?.focus(); return; }
      this.handleInvite(code);
      if (input) input.value = '';
      this.app.ui.showToast('info', this.t('panel.joining', 'Joining via invite code…'));
    });
    document.querySelectorAll('.lobby-page .modal-close').forEach((btn) => {
      btn.addEventListener('click', () => btn.closest('.modal-overlay')?.style.setProperty('display', 'none'));
    });
  }

  onPageClick(e) {
    const tab = e.target.closest('[data-lobby-tab]');
    if (tab) return this.switchTab(tab.dataset.lobbyTab);
    const join = e.target.closest('.join-room-btn');
    if (join) return this.joinRoom(join.dataset.roomId);
    const challenge = e.target.closest('.challenge-btn');
    if (challenge) return this.challengeUser(Number(challenge.dataset.userId));
    const copy = e.target.closest('[data-copy-invite]');
    if (copy) {
      navigator.clipboard?.writeText(copy.dataset.copyInvite).catch(() => {});
      this.app.ui.showToast('success', this.t('lobby.inviteCopied', 'Invite code copied!'));
    }
  }

  switchTab(tab, { silent = false } = {}) {
    this.tab = tab === 'social' ? 'social' : 'play';
    document.querySelectorAll('[data-lobby-tab]').forEach((b) => {
      const on = b.dataset.lobbyTab === this.tab;
      b.classList.toggle('active', on);
      b.setAttribute('aria-selected', on ? 'true' : 'false');
    });
    document.querySelectorAll('.lobby-pane').forEach((p) => { p.hidden = p.dataset.pane !== this.tab; });
    if (this.tab === 'social') {
      const root = document.getElementById('social-root');
      if (root && this.app.chat) {
        this.app.chat.mount(root);
        this.app.social?.start();
      }
    } else {
      this.app.chat?.closeMobileChat?.();
      if (this.app.social) {
        // keep real-time events; stop polling when the social pane is hidden
        this.app.social.stop();
      }
    }
    if (!silent) this.app.sound?.playSafe('click');
  }

  renderSocialTabBadge() {
    const badge = document.getElementById('social-tab-badge');
    if (!badge || !this.app.social) return;
    const n = (this.app.social.unreadTotal || 0) + (this.app.social.incoming?.length || 0);
    badge.hidden = n <= 0;
    badge.textContent = n > 99 ? '99+' : String(n);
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
    if (update.onlineUsers) { this.onlineUsers = update.onlineUsers; this.renderOnlineUsers(); }
    if (update.openRooms) { this.rooms = update.openRooms; this.renderRooms(); }
    if (update.yourCoins !== undefined && this.app.state.user) {
      this.app.state.user.coins = update.yourCoins;
      this.app.ui.updateUserDisplay(this.app.state.user);
    }
  }

  renderRooms() {
    const container = document.getElementById('rooms-grid');
    if (!container) return;
    const t = (k, fb) => this.t(k, fb);
    if (!this.rooms.length) {
      container.innerHTML = `
        <div class="empty-state" style="grid-column:1/-1;">
          <i class="fa-solid fa-door-closed empty-state-icon" aria-hidden="true"></i>
          <h3 class="empty-state-title">${t('lobby.noOpenRooms', 'No Open Rooms')}</h3>
          <p class="empty-state-message">${t('lobby.noOpenRoomsHint', 'Create a room or duel the AI while you wait.')}</p>
        </div>`;
      return;
    }
    container.innerHTML = [...this.rooms].sort((a, b) => Number(a.hasPassword) - Number(b.hasPassword)).map((room) => {
      const full = room.players >= room.maxPlayers;
      return `<article class="room-card" data-room-id="${this.escapeHtml(room.roomId)}">
        <div class="room-header">
          <span class="room-host"><i class="fa-solid fa-crown" aria-hidden="true"></i> ${this.escapeHtml(room.hostName)}</span>
          <span class="room-badges">
            ${room.isRanked ? `<span class="badge badge-warning">${t('lobby.ranked', 'Ranked')}</span>` : ''}
            ${room.hasPassword ? `<span class="badge badge-info" title="${t('lobby.locked', 'Password protected')}"><i class="fa-solid fa-lock" aria-hidden="true"></i></span>` : ''}
          </span>
        </div>
        <div class="room-meta">
          <span class="room-players"><i class="fa-solid fa-user-group" aria-hidden="true"></i> ${room.players}/${room.maxPlayers} ${t('lobby.players', 'Players')}</span>
        </div>
        <button type="button" class="btn btn-primary btn-block join-room-btn" data-room-id="${this.escapeHtml(room.roomId)}" ${full ? 'disabled' : ''}>
          <i class="fa-solid fa-right-to-bracket" aria-hidden="true"></i> ${full ? t('lobby.full', 'Full') : t('lobby.join', 'Join')}
        </button>
      </article>`;
    }).join('');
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
          <h3 class="empty-state-title">${t('lobby.noOnline', 'Nobody online yet')}</h3>
          <p class="empty-state-message">${t('lobby.noOnlineHint', 'Open the game on a second device to duel a friend.')}</p>
        </div>`;
      return;
    }
    const meId = this.app.state.user?.id;
    container.innerHTML = this.onlineUsers.map((user) => `
      <div class="online-user" data-user-id="${user.id}">
        <span class="presence-dot ${user.inDuel ? 'busy' : 'on'}" aria-hidden="true"></span>
        <img src="${this.escapeHtml(user.avatarUrl || user.avatar_url || '/assets/avatars/default.png?v=2')}" alt="" class="user-avatar-sm">
        <div class="online-user-info">
          <span class="online-user-name">${this.escapeHtml(user.username)}</span>
          <span class="online-user-status">${user.inDuel ? t('lobby.inDuel', 'In Duel') : t('lobby.available', 'Available')}</span>
        </div>
        ${!user.inDuel && user.id !== meId ? `<button type="button" class="btn btn-ghost btn-sm challenge-btn" data-user-id="${user.id}">${t('lobby.challenge', 'Challenge')}</button>` : ''}
      </div>`).join('');
  }

  renderCurrentRoom() {
    const section = document.getElementById('current-room-section');
    const info = document.getElementById('room-info');
    if (!section || !info) return;
    if (!this.currentRoomId) { section.classList.add('hidden'); return; }
    section.classList.remove('hidden');
    const r = this.currentRoom;
    info.innerHTML = `<div class="room-info-row"><i class="fa-solid fa-hashtag" aria-hidden="true"></i><code>${this.escapeHtml(this.currentRoomId)}</code></div>
      ${r ? `<div class="room-info-row"><i class="fa-solid fa-user-group" aria-hidden="true"></i>${(r.players?.length || 1)}/${r.maxPlayers || 2} ${this.t('lobby.players', 'Players')}</div>
      <div class="room-info-row"><i class="fa-solid fa-trophy" aria-hidden="true"></i>${r.ranked ? this.t('lobby.ranked', 'Ranked') : this.t('lobby.casual', 'Casual')}</div>` : `<div class="room-info-row"><i class="fa-solid fa-spinner" aria-hidden="true"></i>${this.t('lobby.waiting', 'Waiting for players...')}</div>`}`;
    if (!r?.players) document.getElementById('room-players').innerHTML = '';
  }

  handleCreateRoomResponse(response) {
    if (response.success) {
      this.closeModal('create-room-modal');
      this.currentRoomId = response.roomId;
      this.currentRoom = null;
      this.renderCurrentRoom();
    } else {
      this.app.ui.showToast('error', response.message || this.t('lobby.createRoom', 'Create Room'));
    }
  }

  handleJoinRoomResponse(response) {
    if (response.success) {
      this.currentRoomId = response.room.roomId;
      this.currentRoom = response.room;
      this.renderCurrentRoom();
      this.renderRoomPlayers(response.room.players || []);
      if (!location.hash.startsWith('#lobby')) this.app.router.navigate('#lobby');
    } else {
      this.app.ui.showToast('error', response.message || this.t('lobby.join', 'Join'));
    }
  }

  handleLeaveRoomResponse() {
    this.currentRoomId = null;
    this.currentRoom = null;
    this.renderCurrentRoom();
  }

  handleRoomUpdate(room) {
    if (this.currentRoomId === room.roomId) {
      this.currentRoom = room;
      this.renderCurrentRoom();
      this.renderRoomPlayers(room.players || []);
    }
    this.renderRooms();
  }

  handleUserJoined(user) {
    this.onlineUsers = [...this.onlineUsers.filter((u) => u.id !== user.id), user];
    this.renderOnlineUsers();
  }

  handleUserLeft(user) {
    this.onlineUsers = this.onlineUsers.filter((u) => u.id !== user.id);
    this.renderOnlineUsers();
  }

  handleCreateInviteResponse(response) {
    if (response.success) {
      this.closeModal('create-invite-modal');
      this.showInviteResult(response.inviteCode, response.inviteUrl);
    } else {
      this.app.ui.showToast('error', response.error || this.t('lobby.createInvite', 'Create Invite'));
    }
  }

  handleAcceptInviteResponse(response) {
    if (response.success) {
      this.currentRoomId = response.roomId;
      this.currentRoom = null;
      this.renderCurrentRoom();
      if (!location.hash.startsWith('#lobby')) this.app.router.navigate('#lobby');
    } else {
      this.app.ui.showToast('error', response.error || this.t('lobby.join', 'Join'));
    }
  }

  async joinRoom(roomId) {
    const room = this.rooms.find((r) => r.roomId === roomId) || (this.currentRoom?.roomId === roomId ? this.currentRoom : null);
    const locked = room?.hasPassword ?? room?.password ?? false;
    let password = '';
    if (locked) {
      password = await this.app.ui.prompt(this.t('auth.password', 'Password'), '');
      if (password === null) return;
    }
    this.app.ws.sendJoinRoom(roomId, password);
  }

  leaveRoom() {
    this.app.ws.sendLeaveRoom();
    this.currentRoomId = null;
    this.currentRoom = null;
    this.renderCurrentRoom();
  }

  setReady(ready) {
    const readyBtn = document.getElementById('ready-btn');
    const unreadyBtn = document.getElementById('unready-btn');
    if (readyBtn) readyBtn.style.display = ready ? 'none' : 'block';
    if (unreadyBtn) unreadyBtn.style.display = ready ? 'block' : 'none';
  }

  async challengeUser(userId) {
    try {
      const result = await this.app.api.createInvite(1, 24);
      if (result.success) {
        this.showInviteResult(result.invite_code, result.invite_url);
        this.app.ui.showToast('success', `${this.t('lobby.challenge', 'Challenge')}: ${result.invite_code}`);
      }
    } catch (error) {
      this.app.ui.showToast('error', this.t('lobby.challengeFailed', 'Failed to send challenge'));
    }
  }

  renderRoomPlayers(players) {
    const container = document.getElementById('room-players');
    if (!container) return;
    const meId = this.app.state.user?.id;
    container.innerHTML = (players || []).map((p) => `
      <div class="room-player ${p.userId === meId ? 'you' : ''}">
        <img src="${this.escapeHtml(p.avatarUrl || p.avatar_url || '/assets/avatars/default.png?v=2')}" alt="" class="user-avatar-sm">
        <div class="room-player-info">
          <span class="room-player-name">${this.escapeHtml(p.username)}${p.userId === meId ? ` (${this.t('social.you', 'You')})` : ''}</span>
        </div>
      </div>`).join('');
  }

  openModal(id) { const el = document.getElementById(id); if (el) el.style.display = 'flex'; }
  closeModal(id) { const el = document.getElementById(id); if (el) el.style.display = 'none'; }
  openCreateRoomModal() { this.openModal('create-room-modal'); }
  closeCreateRoomModal() { this.closeModal('create-room-modal'); }
  openCreateInviteModal() { this.openModal('create-invite-modal'); }
  closeCreateInviteModal() { this.closeModal('create-invite-modal'); }

  async createRoom() {
    const ranked = !!document.getElementById('room-ranked')?.checked;
    const password = document.getElementById('room-password')?.value || '';
    this.app.ws.sendCreateRoom(ranked, password, 2);
  }

  async createInvite() {
    const maxUses = parseInt(document.getElementById('invite-max-uses')?.value || '1', 10);
    const expiresHours = parseInt(document.getElementById('invite-expires')?.value || '24', 10);
    try {
      const result = await this.app.api.createInvite(maxUses || 1, expiresHours || 24);
      if (result.success) {
        this.showInviteResult(result.invite_code, result.invite_url);
        this.loadInvites();
      }
    } catch (e) {
      this.app.ui.showToast('error', e.message || this.t('panel.inviteFailed', 'Failed to create invite'));
    }
  }

  async loadInvites() {
    const box = document.getElementById('lobby-invites');
    if (!box) return;
    try {
      const res = await this.app.api.getInvites();
      const list = (res.invites || []).filter((i) => i.is_active !== 0).slice(0, 4);
      if (!list.length) { box.hidden = true; box.innerHTML = ''; return; }
      box.hidden = false;
      box.innerHTML = `<div class="lobby-invites-head"><i class="fa-solid fa-ticket" aria-hidden="true"></i> ${this.t('panel.yourInvites', 'Your active invites')}</div>
        ${list.map((i) => `<button type="button" class="invite-chip" data-copy-invite="${this.escapeHtml(i.code)}" title="${this.t('common.copy', 'Copy')}">
          <code>${this.escapeHtml(i.code)}</code><span>${i.uses}/${i.max_uses}</span><i class="fa-solid fa-copy" aria-hidden="true"></i>
        </button>`).join('')}`;
    } catch (e) { /* not logged in / offline: fine */ }
  }

  showInviteResult(code, url) {
    this.closeModal('create-invite-modal');
    const codeEl = document.getElementById('invite-code-display');
    const urlEl = document.getElementById('invite-url-display');
    if (codeEl) codeEl.textContent = code || '';
    if (urlEl) urlEl.value = url || '';
    this.openModal('invite-result-modal');
  }

  closeInviteResultModal() { this.closeModal('invite-result-modal'); }

  openQuickDuelModal() {
    this.loadDecksForQuickDuel();
    this.openModal('quick-duel-modal');
  }

  closeQuickDuelModal() { this.closeModal('quick-duel-modal'); }

  async loadDecksForQuickDuel() {
    try {
      const result = await this.app.api.getDecks();
      if (result.success) {
        const select = document.getElementById('quick-duel-deck');
        if (select) select.innerHTML = result.decks.map((deck) => `<option value="${deck.id}">${this.escapeHtml(deck.name)} (${deck.main_count}/60)</option>`).join('');
      }
    } catch (error) { console.error('Load decks error:', error); }
  }

  async startQuickDuel() {
    const deckId = parseInt(document.getElementById('quick-duel-deck')?.value || '', 10);
    const difficulty = parseInt(document.getElementById('quick-duel-difficulty')?.value || '1', 10);
    if (!deckId) { this.app.ui.showToast('error', this.t('lobby.selectDeckFirst', 'Please select a deck')); return; }
    this.closeQuickDuelModal();
    this.app.ws.sendStartAIDuel(deckId, difficulty);
  }

  handleInvite(code) {
    this.inviteCode = code;
    this.app.ws.sendAcceptInvite(String(code || '').toUpperCase());
  }

  handleAIDuelResponse(response) {
    if (response.success) this.app.router.navigate('#duel/' + response.duelId);
    else this.app.ui.showToast('error', response.error || 'Failed to start AI duel');
  }

  escapeHtml(text) {
    if (!text) return '';
    const div = document.createElement('div');
    div.textContent = text;
    return div.innerHTML.replace(/"/g, '&quot;');
  }
}

window.Lobby = Lobby;

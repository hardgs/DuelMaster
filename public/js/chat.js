// SocialView — coherent friends + conversations workspace inside the Lobby's SOCIAL tab.
// Desktop: two-pane workspace. Mobile: list -> full-screen conversation with back button.
class SocialView {
  constructor(app, store) {
    this.app = app;
    this.store = store || app.social;
    this.el = null;
    this.drafts = {};
    this.scrollPos = {};
    this.searchTimer = null;
    this._unsub = null;
    this._vv = null;
    this._onVV = () => this.applyViewport();
    this._onResize = () => this.onResize();
    this._onKey = (e) => { if (e.key === 'Escape' && this.isMobileChat()) this.backToList(); };
  }

  t(key, params) { return this.app.i18n.t(key, params); }

  esc(s) {
    return String(s ?? '').replace(/[&<>"]/g, (c) => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;' }[c]));
  }

  time(iso) {
    if (!iso) return '';
    const d = new Date(iso);
    if (Number.isNaN(d.getTime())) return '';
    const lang = this.app.i18n.lang || 'en';
    const same = d.toDateString() === new Date().toDateString();
    return same
      ? d.toLocaleTimeString(lang, { hour: '2-digit', minute: '2-digit' })
      : d.toLocaleDateString(lang, { month: 'short', day: 'numeric' });
  }

  isMobileChat() {
    return document.body.classList.contains('social-chat-open');
  }

  mount(container) {
    if (!container) return;
    if (this.el && this.el.parentElement === container) { this.renderAll(); return; }
    this.destroy();
    this.el = container;
    container.innerHTML = `
      <div class="social-app" data-view="list">
        <aside class="social-side" aria-label="${this.esc(this.t('social.title'))}">
          <form class="social-search-form" data-s="search" role="search">
            <i class="fa-solid fa-magnifying-glass" aria-hidden="true"></i>
            <input type="search" data-search-input maxlength="40" autocomplete="off"
              placeholder="${this.esc(this.t('social.searchPlayers'))}" aria-label="${this.esc(this.t('social.searchPlayers'))}">
            <button type="submit" class="social-icon-btn" aria-label="${this.esc(this.t('common.search'))}"><i class="fa-solid fa-arrow-right" aria-hidden="true"></i></button>
          </form>
          <div class="social-results" data-results hidden></div>
          <div class="social-side-scroll" data-side-scroll>
            <div data-requests></div>
            <div class="social-list-head">
              <h3><i class="fa-solid fa-comments" aria-hidden="true"></i> ${this.esc(this.t('social.conversations'))}</h3>
              <button type="button" class="social-icon-btn" data-s="refresh" aria-label="${this.esc(this.t('lobby.refresh'))}"><i class="fa-solid fa-rotate" aria-hidden="true"></i></button>
            </div>
            <div class="social-convs" data-convs></div>
          </div>
        </aside>
        <section class="social-chat" aria-live="polite">
          <div class="social-empty" data-empty>
            <i class="fa-solid fa-comments" aria-hidden="true"></i>
            <h3>${this.esc(this.t('social.emptyTitle'))}</h3>
            <p>${this.esc(this.t('social.emptyHint'))}</p>
          </div>
          <div class="social-chat-inner" data-chat hidden>
            <header class="social-chat-head">
              <button type="button" class="social-icon-btn social-back" data-s="back" aria-label="${this.esc(this.t('social.back'))}"><i class="fa-solid fa-arrow-left" aria-hidden="true"></i></button>
              <img class="social-avatar" data-chat-avatar src="/assets/avatars/default.png" alt="">
              <div class="social-chat-who">
                <b data-chat-name></b>
                <span data-chat-status class="social-status"></span>
              </div>
              <button type="button" class="social-icon-btn" data-s="profile" aria-label="${this.esc(this.t('social.viewProfile'))}" title="${this.esc(this.t('social.viewProfile'))}"><i class="fa-solid fa-user" aria-hidden="true"></i></button>
              <button type="button" class="social-icon-btn social-danger" data-s="remove" aria-label="${this.esc(this.t('social.removeFriend'))}" title="${this.esc(this.t('social.removeFriend'))}"><i class="fa-solid fa-user-minus" aria-hidden="true"></i></button>
            </header>
            <div class="social-messages" data-messages tabindex="0"></div>
            <div class="social-error" data-error hidden></div>
            <form class="social-composer" data-s="composer">
              <button type="button" class="social-icon-btn" data-s="invite" aria-label="${this.esc(this.t('social.inviteToRoom'))}" title="${this.esc(this.t('social.inviteToRoom'))}"><i class="fa-solid fa-gamepad" aria-hidden="true"></i></button>
              <input data-input type="text" maxlength="1000" autocomplete="off" enterkeyhint="send"
                placeholder="${this.esc(this.t('social.messagePh'))}" aria-label="${this.esc(this.t('social.messagePh'))}">
              <button type="submit" class="social-send-btn" aria-label="${this.esc(this.t('social.send'))}"><i class="fa-solid fa-paper-plane" aria-hidden="true"></i></button>
            </form>
          </div>
        </section>
      </div>`;
    this.bind();
    this._unsub = this.store.subscribe((type, data) => this.onStore(type, data));
    this.applyViewport();
    if (window.visualViewport) {
      this._vv = window.visualViewport;
      this._vv.addEventListener('resize', this._onVV);
      this._vv.addEventListener('scroll', this._onVV);
    }
    document.addEventListener('keydown', this._onKey);
    window.addEventListener('resize', this._onResize);
    this.renderAll();
    this.onResize();
  }

  destroy() {
    if (this.el) this.saveScroll();
    this._unsub?.(); this._unsub = null;
    if (this._vv) { this._vv.removeEventListener('resize', this._onVV); this._vv.removeEventListener('scroll', this._onVV); this._vv = null; }
    document.removeEventListener('keydown', this._onKey);
    window.removeEventListener('resize', this._onResize);
    document.body.classList.remove('social-chat-open');
    document.documentElement.style.removeProperty('--social-vh');
    clearTimeout(this.searchTimer);
    this.el = null;
  }

  applyViewport() {
    if (!this.el || !window.visualViewport) return;
    document.documentElement.style.setProperty('--social-vh', `${Math.round(window.visualViewport.height)}px`);
  }

  onResize() {
    if (!this.el) return;
    const open = this.store.selectedPeerId && this.el.querySelector('.social-app.chat-open');
    const mobile = window.matchMedia('(max-width: 819px)').matches;
    document.body.classList.toggle('social-chat-open', !!(open && mobile));
    if (!mobile) document.body.classList.remove('social-chat-open');
  }

  bind() {
    const root = this.el;
    root.addEventListener('click', (e) => this.onClick(e));
    root.addEventListener('submit', (e) => this.onSubmit(e));
    root.addEventListener('input', (e) => {
      if (e.target.matches('[data-input]')) {
        const peer = this.store.selectedPeerId;
        if (peer) this.drafts[peer] = e.target.value;
      }
      if (e.target.matches('[data-search-input]')) {
        clearTimeout(this.searchTimer);
        const q = e.target.value;
        this.searchTimer = setTimeout(() => this.store.search(q), 280);
      }
    });
    root.addEventListener('scroll', (e) => {
      if (e.target.matches('[data-messages]')) this.onMessagesScroll(e.target);
    }, true);
  }

  async onClick(e) {
    const btn = e.target.closest('[data-s], [data-act]');
    if (!btn || !this.el?.contains(btn)) return;
    const act = btn.dataset.act;
    const id = Number(btn.dataset.id);
    if (act) {
      e.stopPropagation();
      if (btn.disabled) return;
      if (act === 'search-add') return this.store.sendRequest({ id, ...this.store.peer(id) });
      if (act === 'request-cancel') return this.store.cancelRequest({ id });
      if (act === 'request-accept') return this.store.acceptRequest({ id });
      if (act === 'request-decline') return this.store.declineRequest({ id });
      if (act === 'open') return this.openConversation(id);
      if (act === 'retry') {
        const peer = this.store.selectedPeerId;
        btn.disabled = true;
        this.store.retryMessage(peer, btn.dataset.cid).catch((err) => this.showSendError(err.message));
        return;
      }
      if (act === 'join-room') return this.joinInvite(btn);
      if (act === 'load-older') { btn.disabled = true; return this.store.loadOlder(); }
      return;
    }
    const s = btn.dataset.s;
    if (s === 'refresh') return this.store.refresh();
    if (s === 'back') return this.backToList();
    if (s === 'profile' && this.store.selectedPeerId) {
      const id = this.store.selectedPeerId;
      this.closeMobileChat();
      location.hash = `#profile/${id}`;
    } else if (s === 'remove' && this.store.selectedPeerId) {
      const peer = this.store.peer(this.store.selectedPeerId);
      if (!confirm(this.t('social.removeFriendConfirm', { name: peer.username }))) return;
      this.store.removeFriend(peer);
    } else if (s === 'invite' && this.store.selectedPeerId) {
      this.invite();
    }
  }

  async onSubmit(e) {
    const form = e.target.closest('form[data-s]');
    if (!form) return;
    e.preventDefault();
    if (form.dataset.s === 'search') {
      const q = form.querySelector('[data-search-input]').value;
      this.store.search(q);
      return;
    }
    if (form.dataset.s === 'composer') {
      const input = form.querySelector('[data-input]');
      const text = input.value.trim();
      const peer = this.store.selectedPeerId;
      if (!text || !peer) return;
      input.value = '';
      this.drafts[peer] = '';
      this.hideSendError();
      try {
        await this.store.sendMessage(peer, text);
      } catch (err) {
        // keep the text for retry and say clearly what failed
        this.drafts[peer] = text;
        input.value = text;
        this.showSendError(err.message || this.t('social.sendFailed'), peer);
      }
    }
  }

  async invite() {
    const peer = this.store.selectedPeerId;
    if (!peer) return;
    try {
      await this.store.inviteToRoom(peer);
      this.app.ui.showToast('success', this.t('social.inviteSent'));
    } catch (err) {
      this.app.ui.showToast('error', err.message || this.t('social.inviteFailed'));
    }
  }

  async joinInvite(btn) {
    const roomId = btn.dataset.room;
    if (!roomId) return;
    let password = '';
    if (btn.dataset.locked === '1') {
      password = await this.app.ui.prompt(this.t('auth.password'), '');
      if (password === null) return;
    }
    this.closeMobileChat();
    location.hash = '#lobby';
    this.app.ws.sendJoinRoom(roomId, password);
  }

  openConversation(id) {
    const peer = this.store.peer(id);
    this.store.openConversation(Number(id));
    this.el.querySelector('.social-app')?.classList.add('chat-open');
    if (window.matchMedia('(max-width: 819px)').matches) {
      document.body.classList.add('social-chat-open');
    }
    const input = this.el.querySelector('[data-input]');
    if (input) {
      input.value = this.drafts[id] || '';
      if (window.matchMedia('(min-width: 820px)').matches) input.focus({ preventScroll: true });
    }
    // restore previous scroll after the conversation renders
    requestAnimationFrame(() => {
      const box = this.el?.querySelector('[data-messages]');
      if (box && this.scrollPos[id]) box.scrollTop = this.scrollPos[id];
      else if (box) box.scrollTop = box.scrollHeight;
    });
  }

  saveScroll() {
    const peer = this.store.selectedPeerId;
    const box = this.el?.querySelector('[data-messages]');
    if (peer && box) this.scrollPos[peer] = box.scrollTop;
  }

  backToList() {
    this.saveScroll();
    this.closeMobileChat();
    if (this.el) this.el.querySelector('.social-app')?.classList.remove('chat-open');
  }

  closeMobileChat() {
    document.body.classList.remove('social-chat-open');
  }

  onStore(type, data) {
    if (!this.el) return;
    if (type === 'change') this.renderAll();
    else if (type === 'messages') this.onMessages(data);
    else if (type === 'error') this.app.ui.showToast('error', data?.message || this.t('social.loadFailed'));
  }

  renderAll() {
    if (!this.el) return;
    this.renderSearch();
    this.renderRequests();
    this.renderConversations();
    this.renderChat();
    // mobile: keep full-screen chat only while a conversation is selected
    if (!this.store.selectedPeerId) {
      this.el.querySelector('.social-app')?.classList.remove('chat-open');
      document.body.classList.remove('social-chat-open');
    }
  }

  renderSearch() {
    const box = this.el.querySelector('[data-results]');
    if (!box) return;
    const q = this.store.searchQuery;
    if (!this.store.searchResults.length) {
      box.hidden = true;
      box.innerHTML = '';
      return;
    }
    box.hidden = false;
    const meId = Number(this.app.state.user?.id);
    box.innerHTML = `
      <div class="social-results-head"><span>${this.esc(this.t('social.playersFound'))}</span><button type="button" class="social-link" data-s="clear-search">${this.esc(this.t('common.close'))}</button></div>
      ${this.store.searchResults.map((u) => {
        const rel = this.store.relationTo(u);
        let action = `<button type="button" class="btn btn-primary btn-sm" data-act="search-add" data-id="${u.id}"><i class="fa-solid fa-user-plus" aria-hidden="true"></i> ${this.esc(this.t('social.addFriend'))}</button>`;
        if (u.id === meId) action = `<span class="social-chip">${this.esc(this.t('social.you'))}</span>`;
        else if (rel === 'friends') action = `<button type="button" class="btn btn-secondary btn-sm" data-act="open" data-id="${u.id}"><i class="fa-solid fa-comment" aria-hidden="true"></i> ${this.esc(this.t('social.message'))}</button>`;
        else if (rel === 'outgoing') action = `<button type="button" class="btn btn-ghost btn-sm" data-act="request-cancel" data-id="${u.id}"><i class="fa-solid fa-clock" aria-hidden="true"></i> ${this.esc(this.t('social.requestSent'))}</button>`;
        else if (rel === 'incoming') action = `<button type="button" class="btn btn-primary btn-sm" data-act="request-accept" data-id="${u.id}">${this.esc(this.t('social.accept'))}</button>`;
        return `<div class="social-person">
          <img src="${this.esc(u.avatar_url || '/assets/avatars/default.png')}" alt="" class="social-avatar">
          <span class="social-person-name">${this.esc(u.username)} <small>#${u.id}</small></span>
          ${action}
        </div>`;
      }).join('')}`;
    // close search results button
    box.querySelector('[data-s="clear-search"]')?.addEventListener('click', () => {
      this.store.searchQuery = ''; this.store.searchResults = []; box.hidden = true;
      const inp = this.el.querySelector('[data-search-input]'); if (inp) inp.value = '';
    });
  }

  renderRequests() {
    const box = this.el.querySelector('[data-requests]');
    if (!box) return;
    const { incoming, outgoing } = this.store;
    if (!incoming.length && !outgoing.length) { box.innerHTML = ''; return; }
    const row = (u, kind) => `
      <div class="social-request">
        <img src="${this.esc(u.avatar_url || '/assets/avatars/default.png')}" alt="" class="social-avatar">
        <div class="social-request-who"><b>${this.esc(u.username)}</b><small>${this.esc(kind === 'incoming' ? this.t('social.wantsToBeFriend') : this.t('social.requestSent'))}</small></div>
        ${kind === 'incoming'
          ? `<button type="button" class="btn btn-primary btn-sm social-accept" data-act="request-accept" data-id="${u.id}" title="${this.esc(this.t('social.accept'))}" aria-label="${this.esc(this.t('social.accept'))}"><i class="fa-solid fa-check" aria-hidden="true"></i></button>
             <button type="button" class="btn btn-ghost btn-sm" data-act="request-decline" data-id="${u.id}" title="${this.esc(this.t('social.decline'))}" aria-label="${this.esc(this.t('social.decline'))}"><i class="fa-solid fa-xmark" aria-hidden="true"></i></button>`
          : `<button type="button" class="btn btn-ghost btn-sm" data-act="request-cancel" data-id="${u.id}" ${u.pending ? 'disabled' : ''}><i class="fa-solid fa-xmark" aria-hidden="true"></i> ${this.esc(this.t('social.cancel'))}</button>`}
      </div>`;
    box.innerHTML = `
      ${incoming.length ? `<section class="social-req-group"><h4><i class="fa-solid fa-user-clock" aria-hidden="true"></i> ${this.esc(this.t('social.received'))} <span class="social-badge">${incoming.length}</span></h4>${incoming.map((u) => row(u, 'incoming')).join('')}</section>` : ''}
      ${outgoing.length ? `<section class="social-req-group"><h4><i class="fa-solid fa-paper-plane" aria-hidden="true"></i> ${this.esc(this.t('social.sent'))} <span class="social-badge muted">${outgoing.length}</span></h4>${outgoing.map((u) => row(u, 'outgoing')).join('')}</section>` : ''}`;
  }

  renderConversations() {
    const box = this.el.querySelector('[data-convs]');
    if (!box) return;
    const list = this.store.conversations.length ? this.store.conversations : this.store.friends.map((f) => ({ ...f, last_message: null, unread: 0 }));
    if (!list.length) {
      box.innerHTML = `<div class="social-empty-side">
        <i class="fa-solid fa-user-group" aria-hidden="true"></i>
        <p>${this.esc(this.t('social.noFriends'))}</p>
        <small>${this.esc(this.t('social.noFriendsHint'))}</small>
      </div>`;
      return;
    }
    box.innerHTML = list.map((c) => {
      const active = Number(this.store.selectedPeerId) === c.id;
      const preview = c.last_message
        ? `${c.last_message.mine ? this.esc(this.t('social.you')) + ': ' : ''}${c.last_message.invite_room ? '<i class="fa-solid fa-gamepad" aria-hidden="true"></i> ' + this.esc(this.t('social.roomInvite')) : this.esc(c.last_message.body || '')}`
        : this.esc(this.t('social.startConversation'));
      return `<button type="button" class="social-conv${active ? ' active' : ''}" data-act="open" data-id="${c.id}" aria-current="${active ? 'true' : 'false'}">
        <span class="social-avatar-wrap">
          <img src="${this.esc(c.avatar_url || '/assets/avatars/default.png')}" alt="" class="social-avatar">
          <span class="presence-dot ${c.online ? 'on' : ''}" title="${this.esc(c.online ? this.t('social.online') : this.t('social.offline'))}"></span>
        </span>
        <span class="social-conv-main">
          <span class="social-conv-top"><b>${this.esc(c.username)}</b><time>${this.esc(this.time(c.last_message?.created_at))}</time></span>
          <span class="social-conv-bottom"><span class="social-preview" dir="auto">${preview}</span>${c.unread ? `<span class="social-badge" aria-label="${this.esc(this.t('social.unread', { n: c.unread }))}">${c.unread > 99 ? '99+' : c.unread}</span>` : ''}</span>
        </span>
      </button>`;
    }).join('');
  }

  renderChat() {
    const peerId = this.store.selectedPeerId;
    const empty = this.el.querySelector('[data-empty]');
    const chat = this.el.querySelector('[data-chat]');
    if (!chat || !empty) return;
    if (!peerId) {
      chat.hidden = true; empty.hidden = false;
      return;
    }
    empty.hidden = true; chat.hidden = false;
    const peer = this.store.peer(peerId);
    const avatar = chat.querySelector('[data-chat-avatar]');
    const url = peer.avatar_url || '/assets/avatars/default.png';
    if (avatar.getAttribute('src') !== url) avatar.src = url;
    chat.querySelector('[data-chat-name]').textContent = peer.username;
    const status = chat.querySelector('[data-chat-status]');
    status.textContent = peer.online ? this.t('social.online') : this.t('social.offline');
    status.classList.toggle('on', !!peer.online);
    chat.querySelector('.social-back').style.display = '';
    const input = chat.querySelector('[data-input]');
    if (input && document.activeElement !== input) input.value = this.drafts[peerId] || '';
    this.renderMessages(peerId, { stickToBottom: true });
  }

  renderMessages(peerId, { stickToBottom = false, prependHeight = null } = {}) {
    const box = this.el?.querySelector('[data-messages]');
    if (!box) return;
    const messages = this.store.messages[peerId] || [];
    const nearBottom = box.scrollHeight - box.scrollTop - box.clientHeight < 90;
    const prevTop = box.scrollTop, prevHeight = box.scrollHeight;
    const frag = document.createDocumentFragment();
    if (this.store.hasMore[peerId] !== false && messages.length) {
      const moreBtn = document.createElement('button');
      moreBtn.type = 'button';
      moreBtn.className = 'social-load-more';
      moreBtn.dataset.act = 'load-older';
      moreBtn.textContent = this.store.loadingPeer.has(peerId) ? this.t('common.loading') : this.t('social.loadOlder');
      moreBtn.disabled = this.store.loadingPeer.has(peerId);
      frag.appendChild(moreBtn);
    }
    if (!messages.length) {
      const empty = document.createElement('div');
      empty.className = 'social-no-msgs';
      const icon = document.createElement('i'); icon.className = 'fa-solid fa-comments'; icon.setAttribute('aria-hidden', 'true');
      const p = document.createElement('p'); p.textContent = this.t('social.noMessages');
      const sm = document.createElement('small'); sm.textContent = this.t('social.sayHi', { name: this.store.peer(peerId).username });
      empty.append(icon, p, sm);
      frag.appendChild(empty);
    }
    let lastDate = '';
    for (const m of messages) {
      const day = new Date(m.created_at).toDateString();
      if (day && day !== lastDate) {
        lastDate = day;
        const sep = document.createElement('div'); sep.className = 'social-day';
        const d = new Date(m.created_at);
        sep.textContent = d.toLocaleDateString(this.app.i18n.lang || 'en', { weekday: 'short', month: 'short', day: 'numeric' });
        frag.appendChild(sep);
      }
      frag.appendChild(this.messageNode(m));
    }
    box.replaceChildren(frag);
    if (prependHeight) box.scrollTop = box.scrollHeight - prevHeight + prevTop;
    else if (stickToBottom && nearBottom) box.scrollTop = box.scrollHeight;
    else if (nearBottom) box.scrollTop = box.scrollHeight;
  }

  messageNode(m) {
    const row = document.createElement('div');
    row.className = `social-msg ${m.mine ? 'mine' : 'theirs'}${m.pending ? ' pending' : ''}${m.failed ? ' failed' : ''}`;
    if (m.invite_room) {
      const card = document.createElement('div');
      card.className = 'social-invite-card';
      const head = document.createElement('div'); head.className = 'social-invite-head';
      const icon = document.createElement('i'); icon.className = `fa-solid fa-${m.invite_locked ? 'lock' : 'gamepad'}`; icon.setAttribute('aria-hidden', 'true');
      const title = document.createElement('b'); title.textContent = this.t('social.roomInvite');
      head.append(icon, title);
      const meta = document.createElement('p');
      meta.dir = 'auto';
      const state = m.invite?.state || 'gone';
      const labels = {
        open: this.t('social.inviteOpen'), full: this.t('social.inviteFull'),
        started: this.t('social.inviteStarted'), gone: this.t('social.inviteGone'),
      };
      meta.textContent = `${this.t('social.room')} ${m.invite_room} · ${labels[state] || labels.gone}${m.invite_locked ? ` · ${this.t('social.locked')}` : ''}`;
      card.append(head, meta);
      if (state === 'open' && !m.mine) {
        const join = document.createElement('button');
        join.type = 'button'; join.className = 'btn btn-primary btn-sm';
        join.dataset.act = 'join-room'; join.dataset.room = m.invite_room;
        if (m.invite_locked) join.dataset.locked = '1';
        const ji = document.createElement('i'); ji.className = `fa-solid fa-${m.invite_locked ? 'lock' : 'right-to-bracket'}`; ji.setAttribute('aria-hidden', 'true');
        join.append(ji, ` ${this.t('lobby.join')}`);
        card.append(join);
      }
      if (m.body && m.body !== 'Room invite') {
        const txt = document.createElement('p'); txt.className = 'social-invite-text'; txt.textContent = m.body; card.append(txt);
      }
      row.append(card);
    } else {
      const bubble = document.createElement('div');
      bubble.className = 'social-bubble';
      bubble.dir = 'auto';
      bubble.textContent = m.body || '';
      row.append(bubble);
    }
    const meta = document.createElement('div');
    meta.className = 'social-msg-meta';
    if (m.pending) { meta.innerHTML = '<i class="fa-solid fa-clock" aria-hidden="true"></i>'; }
    else if (m.failed) {
      const retry = document.createElement('button');
      retry.type = 'button'; retry.className = 'social-retry'; retry.dataset.act = 'retry'; retry.dataset.cid = m.client_id || '';
      retry.innerHTML = '<i class="fa-solid fa-rotate-right" aria-hidden="true"></i> ';
      retry.append(this.t('social.retry'));
      meta.append(retry);
    } else {
      meta.textContent = `${this.time(m.created_at)}${m.mine ? (m.read_at ? ' ✓✓' : ' ✓') : ''}`;
    }
    row.append(meta);
    return row;
  }

  onMessages(data) {
    if (!this.el || !data) return;
    const peer = Number(data.peer);
    if (data.reset) this.drafts[peer] = this.drafts[peer] || '';
    // prepending older history keeps the current reading position
    if (data.before) {
      const box = this.el.querySelector('[data-messages]');
      const prevH = box?.scrollHeight || 0;
      const prevTop = box?.scrollTop || 0;
      this.renderMessages(peer);
      if (box) box.scrollTop = box.scrollHeight - prevH + prevTop;
    } else {
      const box = this.el.querySelector('[data-messages]');
      const stick = !box || box.scrollHeight - box.scrollTop - box.clientHeight < 120;
      this.renderMessages(peer, { stickToBottom: stick });
    }
    this.renderConversations();
    this.renderRequests();
  }

  async onMessagesScroll(box) {
    if (box.scrollTop > 40) return;
    const peer = this.store.selectedPeerId;
    if (!peer || this.store.hasMore[peer] === false || this.store.loadingPeer.has(peer)) return;
    this.store.loadOlder();
  }

  showSendError(message, peerId) {
    const box = this.el?.querySelector('[data-error]');
    if (!box) return;
    box.hidden = false;
    box.innerHTML = `<span>${this.esc(message || this.t('social.sendFailed'))}</span>`;
    const retry = document.createElement('button');
    retry.type = 'button'; retry.className = 'social-link'; retry.textContent = this.t('social.retry');
    retry.addEventListener('click', () => {
      const peer = peerId || this.store.selectedPeerId;
      const text = this.drafts[peer] || '';
      if (!peer || !text) return;
      this.hideSendError();
      this.drafts[peer] = '';
      const input = this.el.querySelector('[data-input]'); if (input) input.value = '';
      this.store.sendMessage(peer, text).catch((err) => {
        this.drafts[peer] = text; if (input) input.value = text;
        this.showSendError(err.message || this.t('social.sendFailed'), peer);
      });
    });
    box.append(' ', retry);
  }

  hideSendError() {
    const box = this.el?.querySelector('[data-error]');
    if (box) { box.hidden = true; box.textContent = ''; }
  }
}

window.SocialView = SocialView;

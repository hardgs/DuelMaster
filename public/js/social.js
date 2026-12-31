// SocialStore — one source of truth for friends, requests, conversations, unread counts and presence.
class SocialStore {
  constructor(app) {
    this.app = app;
    this.friends = [];
    this.incoming = [];
    this.outgoing = [];
    this.conversations = [];
    this.unreadTotal = 0;
    this.searchResults = [];
    this.searchQuery = '';
    this.messages = {};        // peerId -> array (oldest first)
    this.hasMore = {};         // peerId -> bool
    this.loadingPeer = new Set();
    this.selectedPeerId = null;
    this.active = false;
    this.listeners = new Set();
    this.pollTimer = null;
    this.lastClientId = 0;
    window.addEventListener('dm-chat', (e) => this.onEvent(e.detail));
    window.addEventListener('dm-ws-open', () => { if (this.active) this.refresh(); });
  }

  subscribe(fn) { this.listeners.add(fn); return () => this.listeners.delete(fn); }
  emit(type, data) { for (const fn of this.listeners) { try { fn(type, data); } catch (e) { console.error(e); } } }
  socketLive() { const ws = this.app.ws; return !!(ws?.connected && ws?.authenticated); }
  me() { return this.app.state.user; }

  async start() {
    this.active = true;
    await this.refresh();
    this.syncPolling();
  }

  stop() {
    this.active = false;
    clearInterval(this.pollTimer);
    this.pollTimer = null;
  }

  syncPolling() {
    clearInterval(this.pollTimer);
    this.pollTimer = null;
    if (!this.active || this.socketLive()) return;
    // HTTP fallback: modest polling only while the social view is visible and the socket is offline
    this.pollTimer = setInterval(() => {
      if (!this.active || this.socketLive()) { this.syncPolling(); return; }
      this.refresh();
      if (this.selectedPeerId) this.syncSelected();
    }, 10000);
  }

  async refresh() {
    if (!this.me()) return;
    try {
      const res = await this.app.api.getSocialState();
      if (!res?.success) return;
      this.friends = res.friends || [];
      this.incoming = res.incoming || [];
      this.outgoing = res.outgoing || [];
      this.conversations = res.conversations || [];
      this.unreadTotal = res.unreadTotal || 0;
      this.syncPolling();
      this.emit('change');
    } catch (e) {
      if (e.status === 401) return;
      this.emit('error', e);
    }
  }

  reset() {
    this.stop();
    this.friends = []; this.incoming = []; this.outgoing = []; this.conversations = [];
    this.searchResults = []; this.messages = {}; this.hasMore = {}; this.selectedPeerId = null;
    this.unreadTotal = 0;
    this.emit('change');
  }

  peer(id) {
    const n = Number(id);
    return this.friends.find((u) => u.id === n)
      || this.conversations.find((u) => u.id === n)
      || this.outgoing.find((u) => u.id === n)
      || this.incoming.find((u) => u.id === n)
      || this.searchResults.find((u) => u.id === n)
      || { id: n, username: `#${n}`, avatar_url: '/assets/avatars/default.png', online: false };
  }

  relationTo(user) {
    if (user.relation) return user.relation;
    const id = Number(user.id);
    if (this.friends.some((f) => f.id === id) || this.conversations.some((f) => f.id === id)) return 'friends';
    if (this.outgoing.some((f) => f.id === id)) return 'outgoing';
    if (this.incoming.some((f) => f.id === id)) return 'incoming';
    return 'none';
  }

  async search(q) {
    const text = String(q || '').trim();
    this.searchQuery = text;
    if (!text) { this.searchResults = []; this.emit('change'); return; }
    try {
      const res = await this.app.api.searchPlayers(text);
      if (this.searchQuery !== text) return;
      this.searchResults = res.players || [];
      this.emit('change');
    } catch (e) {
      this.searchResults = [];
      this.emit('error', e);
    }
  }

  async sendRequest(user) {
    const id = Number(user.id);
    if (id === Number(this.me()?.id)) { this.app.ui.showToast('warning', this.app.i18n.t('social.selfAdd')); return; }
    const temp = { ...user, request_id: null, pending: true, relation: 'outgoing' };
    if (!this.outgoing.some((o) => o.id === id)) this.outgoing.unshift(temp);
    this.emit('change');
    try {
      const res = await this.app.api.sendFriendRequest(id);
      if (res.status === 'friends') {
        this.outgoing = this.outgoing.filter((o) => o.id !== id);
        this.app.ui.showToast('success', this.app.i18n.t('social.requestAccepted'));
      }
      await this.refresh();
    } catch (e) {
      this.outgoing = this.outgoing.filter((o) => o.id !== id);
      this.emit('change');
      this.app.ui.showToast('error', e.message || this.app.i18n.t('social.requestFailed'));
    }
  }

  async cancelRequest(user) {
    const id = Number(user.id);
    this.outgoing = this.outgoing.filter((o) => o.id !== id);
    this.emit('change');
    try { await this.app.api.cancelFriendRequest(id); await this.refresh(); }
    catch (e) { this.app.ui.showToast('error', e.message || this.app.i18n.t('social.requestFailed')); await this.refresh(); }
  }

  async acceptRequest(user) {
    const id = Number(user.id);
    this.incoming = this.incoming.filter((o) => o.id !== id);
    this.emit('change');
    try { await this.app.api.acceptFriendRequest({ user_id: id }); this.app.ui.showToast('success', this.app.i18n.t('social.nowFriends')); await this.refresh(); }
    catch (e) { this.app.ui.showToast('error', e.message || this.app.i18n.t('social.requestFailed')); await this.refresh(); }
  }

  async declineRequest(user) {
    const id = Number(user.id);
    this.incoming = this.incoming.filter((o) => o.id !== id);
    this.emit('change');
    try { await this.app.api.declineFriendRequest({ user_id: id }); await this.refresh(); }
    catch (e) { this.app.ui.showToast('error', e.message || this.app.i18n.t('social.requestFailed')); await this.refresh(); }
  }

  async removeFriend(user) {
    const id = Number(user.id);
    try {
      await this.app.api.removeFriend(id);
      if (this.selectedPeerId === id) this.closeConversation();
      await this.refresh();
    } catch (e) { this.app.ui.showToast('error', e.message || this.app.i18n.t('social.requestFailed')); }
  }

  openConversation(id) {
    const peerId = Number(id);
    if (!this.relationTo(this.peer(peerId)).includes('friends') && !this.conversations.some((c) => c.id === peerId)) {
      const rel = this.relationTo(this.peer(peerId));
      if (rel !== 'friends') return;
    }
    this.selectedPeerId = peerId;
    this.emit('change');
    return this.loadMessages(peerId, { reset: true });
  }

  closeConversation() {
    this.selectedPeerId = null;
    this.emit('change');
  }

  async loadMessages(peerId, { reset = false, before = null } = {}) {
    const peer = Number(peerId);
    if (this.loadingPeer.has(peer)) return;
    this.loadingPeer.add(peer);
    try {
      if (reset) this.hasMore[peer] = undefined;
      const res = await this.app.api.getMessages(peer, { limit: 50, before });
      const incomingMsgs = res.messages || [];
      const current = reset ? [] : (this.messages[peer] || []);
      const seen = new Set(current.map((m) => m.id));
      this.messages[peer] = before ? [...incomingMsgs.filter((m) => !seen.has(m.id)), ...current] : this.mergeMessages(current, incomingMsgs);
      this.hasMore[peer] = !!res.hasMore;
      if (reset) {
        const conv = this.conversations.find((c) => c.id === peer);
        if (conv && conv.unread) {
          const n = conv.unread;
          conv.unread = 0;
          this.unreadTotal = Math.max(0, this.unreadTotal - n);
        }
        this.markRead(peer);
      }
      this.emit('messages', { peer, reset, before });
    } catch (e) {
      if (e.status !== 401) this.emit('error', e);
    } finally {
      this.loadingPeer.delete(peer);
    }
  }

  mergeMessages(existing, incoming) {
    // A server message can match an optimistic one by id or by client_id. Replace it in place
    // instead of keeping both, otherwise history + live events show the same message twice.
    const all = [];
    const byId = new Map();
    const byClient = new Map();
    const add = (m) => {
      const prev = (m.id != null && byId.get(m.id)) || (m.client_id && byClient.get(m.client_id));
      if (prev) {
        const i = all.indexOf(prev);
        if (i >= 0) all[i] = m; else all.push(m);
      } else {
        all.push(m);
      }
      if (m.id != null) byId.set(m.id, m);
      if (m.client_id) byClient.set(m.client_id, m);
    };
    for (const m of existing) add(m);
    for (const m of incoming) add(m);
    return all.sort((a, b) => String(a.created_at).localeCompare(String(b.created_at)) || String(a.id).localeCompare(String(b.id)));
  }

  async syncSelected() {
    const peer = this.selectedPeerId;
    if (!peer) return;
    try {
      const res = await this.app.api.getMessages(peer, { limit: 50 });
      if (this.selectedPeerId !== peer) return;
      const before = this.messages[peer] || [];
      const merged = this.mergeMessages(before, res.messages || []);
      if (merged.length !== before.length || merged.some((m, i) => m.id !== before[i]?.id)) {
        this.messages[peer] = merged;
        this.emit('messages', { peer });
      }
      this.emit('change');
    } catch (e) { /* silent polling */ }
  }

  async loadOlder() {
    const peer = this.selectedPeerId;
    if (!peer || this.hasMore[peer] === false) return;
    const first = (this.messages[peer] || []).find((m) => typeof m.id === 'number');
    await this.loadMessages(peer, { before: first?.id || null });
  }

  async markRead(peer) {
    try { await this.app.api.markRead(peer); } catch (e) { /* non-fatal */ }
    const conv = this.conversations.find((c) => c.id === Number(peer));
    if (conv) conv.unread = 0;
    this.emit('change');
  }

  async sendMessage(peerId, text) {
    const peer = Number(peerId);
    const body = String(text || '').trim();
    if (!body) return;
    const me = this.me();
    const cid = `c${Date.now()}_${++this.lastClientId}_${Math.random().toString(36).slice(2, 7)}`;
    const temp = {
      id: `tmp:${cid}`, sender_id: me.id, recipient_id: peer, body, client_id: cid,
      created_at: new Date().toISOString(), mine: true, pending: true,
    };
    this.messages[peer] = [...(this.messages[peer] || []), temp];
    this.updateConversationPreview(peer, temp);
    this.emit('messages', { peer });
    try {
      const res = await this.app.api.sendMessage(peer, body, { client_id: cid });
      this.replaceMessage(peer, cid, res.message);
      this.emit('messages', { peer });
      this.emit('change');
    } catch (e) {
      const list = this.messages[peer] || [];
      const item = list.find((m) => m.client_id === cid && m.pending);
      if (item) { item.pending = false; item.failed = true; }
      this.emit('messages', { peer });
      throw e;
    }
  }

  async retryMessage(peerId, clientId) {
    const list = this.messages[peerId] || [];
    const item = list.find((m) => m.client_id === clientId && m.failed);
    if (!item) return;
    this.messages[peerId] = list.filter((m) => m !== item);
    this.emit('messages', { peer: peerId });
    await this.sendMessage(peerId, item.body);
  }

  async inviteToRoom(peerId) {
    const res = await this.app.api.sendMessage(Number(peerId), '', { invite: true });
    this.replaceMessage(peerId, res.message.client_id, res.message);
    this.updateConversationPreview(Number(peerId), res.message);
    this.emit('messages', { peer: Number(peerId) });
    this.emit('change');
  }

  replaceMessage(peerId, clientId, real) {
    const list = this.messages[peerId] || [];
    const idx = list.findIndex((m) => m.client_id === clientId && m.pending);
    if (idx >= 0) { list[idx] = real; this.messages[peerId] = list; return; }
    if (!list.some((m) => m.id === real.id)) {
      this.messages[peerId] = this.mergeMessages(list, [real]);
    }
  }

  updateConversationPreview(peerId, msg) {
    const peer = Number(peerId);
    const conv = this.conversations.find((c) => c.id === peer);
    const preview = {
      id: msg.id, body: msg.body, sender_id: msg.sender_id,
      created_at: msg.created_at, invite_room: msg.invite_room || null, mine: msg.sender_id === this.me()?.id,
    };
    if (conv) {
      conv.last_message = preview;
      this.conversations.sort((a, b) => String(b.last_message?.created_at || '').localeCompare(String(a.last_message?.created_at || '')) || a.username.localeCompare(b.username));
    } else if (this.friends.some((f) => f.id === peer)) {
      this.conversations.push({ ...this.peer(peer), last_message: preview, unread: 0 });
      this.conversations.sort((a, b) => String(b.last_message?.created_at || '').localeCompare(String(a.last_message?.created_at || '')) || a.username.localeCompare(b.username));
    }
  }

  onEvent(msg) {
    if (!msg || !msg.type) return;
    if (msg.type === 'direct_message' && msg.message) this.receiveMessage(msg.message);
    else if (msg.type === 'presence') {
      const id = Number(msg.userId);
      for (const list of [this.friends, this.conversations, this.outgoing, this.incoming]) {
        for (const u of list) if (u.id === id) u.online = !!msg.online;
      }
      this.emit('change');
    } else if (msg.type === 'social') {
      if (msg.event === 'friend_request') {
        this.app.ui.showToast('info', this.app.i18n.t('social.newRequestFrom', { name: msg.from || '' }));
      }
      this.refresh();
    }
  }

  receiveMessage(m) {
    const me = this.me();
    if (!me) return;
    const mine = m.sender_id === me.id;
    const peer = mine ? m.recipient_id : m.sender_id;
    const list = this.messages[peer];
    if (list) {
      const dup = list.some((x) => x.id === m.id) || (m.client_id && list.some((x) => x.client_id === m.client_id && !x.pending));
      if (!dup) list.push(m);
      this.messages[peer] = this.mergeMessages(list, [m]);
    } else if (this.selectedPeerId === peer) {
      this.messages[peer] = [m];
    }
    this.updateConversationPreview(peer, m);
    const viewing = this.active && this.selectedPeerId === peer;
    const conv = this.conversations.find((c) => c.id === peer);
    if (!mine && !viewing) {
      this.unreadTotal++;
      if (conv) conv.unread = (conv.unread || 0) + 1;
      const who = this.peer(peer);
      const snippet = m.invite_room ? this.app.i18n.t('social.roomInvite') : m.body;
      this.app.ui.showToast('info', `${who.username}: ${String(snippet).slice(0, 80)}`);
    }
    if (mine && viewing && m.invite_room === null && m.body && !this.messages[peer].some((x) => x.id === m.id)) {
      this.messages[peer].push(m);
    }
    if (viewing && !mine) this.markRead(peer);
    this.emit('messages', { peer });
    this.emit('change');
  }
}

window.SocialStore = SocialStore;

// ============================================
   // API - REST API Client
   // ============================================

console.log('api.js module executing...');

class API {
  constructor(app) {
    this.app = app;
    this.baseUrl = '/api';
  }
  
  // Authentication (login/register/guest/refresh/logout/me) stays on HTTP because it has to set cookies.
  // Everything else - decks, cards, shop, profile, history, invites - goes over the WebSocket.
  // Preferred transport: WebSocket RPC. Fallback: plain HTTP /api/* (same routes, same cookie auth).
  // The fallback keeps every page working when a proxy blocks /ws or the socket is reconnecting.
  async request(endpoint, options = {}) {
    if (endpoint.startsWith('/auth/')) return this.httpRequest(endpoint, options);

    const method = (options.method || 'GET').toUpperCase();
    const ws = this.app.ws;
    if (ws?.connected && ws?.authenticated) {
      try {
        const result = await ws.rpc(`${method} ${endpoint}`, options.body || null);
        if (result.status >= 400) {
          throw new APIError(result.data?.error || `Request failed (${result.status})`, result.status, result.data || {});
        }
        return result.data;
      } catch (error) {
        if (error instanceof APIError) throw error; // a real server answer, not a transport failure
        // socket dropped mid-request: fall through to HTTP
      }
    }
    return this.httpRequest(endpoint, { ...options, method });
  }

  async httpRequest(endpoint, options = {}, _retried = false) {
    const url = `${this.baseUrl}${endpoint}`;
    const config = {
      method: options.method || 'GET',
      headers: { ...(options.headers || {}) },
      credentials: 'include', // send the httpOnly auth cookies
    };

    if (options.body !== undefined && options.body !== null && config.method !== 'GET') {
      config.headers['Content-Type'] = 'application/json';
      config.body = JSON.stringify(options.body);
    }

    let response;
    try {
      response = await fetch(url, config);
    } catch (error) {
      throw new APIError('Network error. Please check your connection.', 0);
    }

    // Access cookie expired: refresh once and repeat the call
    if (response.status === 401 && !_retried && !endpoint.startsWith('/auth/')) {
      if (await this.tryRefresh()) return this.httpRequest(endpoint, options, true);
    }

    let data = null;
    try { data = await response.json(); } catch (e) { /* non-JSON body */ }

    if (!response.ok) {
      throw new APIError(data?.error || `Request failed (${response.status})`, response.status, data || {});
    }
    return data;
  }

  // Concurrent 401s share one refresh call (refresh tokens rotate, so parallel refreshes would invalidate each other)
  tryRefresh() {
    if (!this._refreshing) {
      this._refreshing = fetch(`${this.baseUrl}/auth/refresh`, { method: 'POST', credentials: 'include' })
        .then((r) => r.ok)
        .catch(() => false)
        .finally(() => { this._refreshing = null; });
    }
    return this._refreshing;
  }

  // ============================================
  // AUTH
  // ============================================
  
  async login(username, password) {
    return this.request('/auth/login', {
      method: 'POST',
      body: { username, password },
    });
  }
  
  async claimDaily() {
    return this.request('/shop/daily', { method: 'POST' });
  }

  async guest() {
    return this.request('/auth/guest', { method: 'POST' });
  }

  async activateDeck(deckId) {
    const result = await this.request(`/decks/${deckId}/activate`, { method: 'POST' });
    this.app.state.invalidateDecksCache();
    return result;
  }

  async register(username, email, password) {
    return this.request('/auth/register', {
      method: 'POST',
      body: { username, email, password },
    });
  }
  
  async refresh() {
    return this.request('/auth/refresh', { method: 'POST' });
  }
  
  async logout() {
    return this.request('/auth/logout', { method: 'POST' });
  }
  
  async me() {
    return this.request('/auth/me');
  }
  
  // ============================================
  // DECKS
  // ============================================
  
  async getDecks() {
    return this.request('/decks');
  }
  
  async getDeck(deckId) {
    return this.request(`/decks/${deckId}`);
  }
  
  async createDeck(name, description = '') {
    return this.request('/decks', {
      method: 'POST',
      body: { name, description },
    });
  }
  
  async updateDeck(deckId, data) {
    const result = await this.request(`/decks/${deckId}`, {
      method: 'PUT',
      body: data,
    });
    this.app.state.invalidateDecksCache();
    return result;
  }
  
  async deleteDeck(deckId) {
    const result = await this.request(`/decks/${deckId}`, {
      method: 'DELETE',
    });
    this.app.state.invalidateDecksCache();
    return result;
  }
  
  async validateDeck(deckId) {
    return this.request(`/decks/${deckId}/validate`, { method: 'POST' });
  }
  
  // ============================================
  // CARDS
  // ============================================
  
  async searchCards(params = {}) {
    const query = new URLSearchParams();
    for (const [key, value] of Object.entries(params)) {
      if (value !== undefined && value !== '' && value !== null) {
        query.append(key, value);
      }
    }
    return this.request(`/cards/search?${query.toString()}`);
  }
  
  async getCard(cardId) {
    return this.request(`/cards/${cardId}`);
  }
  
  async getInventory() {
    return this.request('/cards/inventory/me');
  }
  
  // ============================================
  // SHOP
  // ============================================
  
  async getShop() {
    return this.request('/shop');
  }
  
  async buyItem(itemId, quantity = 1) {
    const result = await this.request('/shop/buy', {
      method: 'POST',
      body: { item_id: itemId, quantity },
    });
    this.app.state.invalidateShopCache();
    return result;
  }
  
  async giftCard(recipientId, cardId, message = '') {
    return this.request('/shop/gift', {
      method: 'POST',
      body: { recipient_id: recipientId, card_id: cardId, message },
    });
  }
  
  // ============================================
  // PROFILE
  // ============================================
  
  async getProfile(userId = null) {
    const endpoint = userId ? `/profile/${userId}` : '/profile/me';
    return this.request(endpoint);
  }
  
  async updateAvatar(avatarUrl) {
    return this.request('/profile/avatar', {
      method: 'PUT',
      body: { avatar_url: avatarUrl },
    });
  }
  
  // ============================================
  // TITLES
  // ============================================
  
  async getTitles() {
    return this.request('/titles');
  }
  
  async equipTitle(titleId) {
    return this.request('/titles/equip', {
      method: 'POST',
      body: { title_id: titleId },
    });
  }
  
  // ============================================
  // HISTORY
  // ============================================
  
  async getHistory(params = {}) {
    const query = new URLSearchParams();
    for (const [key, value] of Object.entries(params)) {
      if (value !== undefined && value !== '' && value !== null) {
        query.append(key, value);
      }
    }
    return this.request(`/history?${query.toString()}`);
  }
  
  async getReplay(duelId) {
    return this.request(`/history/${duelId}`);
  }
  
  // ============================================
  // INVITES
  // ============================================
  
  async createInvite(maxUses = 1, expiresHours = 24) {
    return this.request('/invites', {
      method: 'POST',
      body: { max_uses: maxUses, expires_hours: expiresHours },
    });
  }
  
  async getInvites() {
    return this.request('/invites');
  }
  
  async acceptInvite(inviteCode) {
    return this.request('/invites/accept', {
      method: 'POST',
      body: { invite_code: inviteCode },
    });
  }
  
  // ============================================
  // LEADERBOARD
  // ============================================
  
  async getLeaderboard() {
    return this.request('/leaderboard');
  }

  // ============================================
  // SOCIAL
  // ============================================

  async getSocialState() {
    return this.request('/social/state');
  }

  async searchPlayers(q) {
    return this.request(`/social/players?q=${encodeURIComponent(q || '')}`);
  }

  async getFriends() {
    return this.request('/social/friends');
  }

  async sendFriendRequest(userId) {
    return this.request('/social/requests', { method: 'POST', body: { user_id: userId } });
  }

  async acceptFriendRequest(payload) {
    const body = typeof payload === 'object' ? payload : { user_id: payload };
    return this.request('/social/requests/accept', { method: 'POST', body });
  }

  async declineFriendRequest(payload) {
    const body = typeof payload === 'object' ? payload : { user_id: payload };
    return this.request('/social/requests/decline', { method: 'POST', body });
  }

  async cancelFriendRequest(userId) {
    return this.request('/social/requests/cancel', { method: 'POST', body: { user_id: userId } });
  }

  async removeFriend(userId) {
    return this.request(`/social/friends/${userId}`, { method: 'DELETE' });
  }

  async getConversations() {
    return this.request('/social/conversations');
  }

  async getMessages(userId, { limit = 50, before = null } = {}) {
    const query = new URLSearchParams();
    query.set('limit', String(limit));
    if (before) query.set('before', String(before));
    return this.request(`/social/messages/${userId}?${query.toString()}`);
  }

  async sendMessage(to, body = '', { client_id = null, invite = false } = {}) {
    return this.request('/social/messages', { method: 'POST', body: { to, body, client_id, invite } });
  }

  async markRead(peer, upToId = null) {
    return this.request('/social/messages/read', { method: 'POST', body: { peer, up_to_id: upToId } });
  }
}

// Custom error class
class APIError extends Error {
  constructor(message, status, data = {}) {
    super(message);
    this.name = 'APIError';
    this.status = status;
    this.data = data;
  }
}

// Expose to window
window.API = API;
window.APIError = APIError;
// ============================================
   // State - Global State Management
   // ============================================

console.log('state.js module executing...');

class State {
  constructor() {
    this.user = null;
    this.remember = false;
    this.intendedRoute = null;
    this.intendedParams = null;
    
    // Cache
    this.cardsCache = new Map();
    this.decksCache = null;
    this.shopCache = null;
    this.titlesCache = null;
    
    // UI State
    this.loading = false;
    this.toasts = [];
    this.modals = [];
    
    // Duel State
    this.currentDuel = null;
    this.duelState = null;
    this.selectedCards = new Set();
    this.draggedCard = null;
    
    // Event listeners
    this.listeners = new Map();
  }
  
  // User management
  // Auth tokens live ONLY in httpOnly cookies (set by the server). The old code expected tokens in
  // the JSON response and stored them in localStorage, where any XSS could steal them.
  // We persist just the public user object so the UI can render before /auth/me answers.
  setUser(user, options = {}) {
    this.user = user;

    if (options.remember !== undefined) this.remember = !!options.remember;
    const store = this.remember ? localStorage : sessionStorage;
    const other = this.remember ? sessionStorage : localStorage;
    try {
      other.removeItem('yugioh_user');
      store.setItem('yugioh_user', JSON.stringify(user));
    } catch (e) { /* storage unavailable (private mode) - not fatal */ }

    this.emit('user:change', user);
  }

  getUser() {
    return this.user;
  }

  isAuthenticated() {
    return !!this.user;
  }

  // REST calls authenticate with cookies (credentials: 'include'); no Authorization header needed
  getAuthHeaders() {
    return {};
  }

  clear() {
    this.user = null;
    this.remember = false;
    this.decksCache = null;
    this.shopCache = null;
    this.titlesCache = null;
    this.currentDuel = null;
    this.duelState = null;
    this.selectedCards.clear();
    this.draggedCard = null;

    try {
      localStorage.removeItem('yugioh_user');
      sessionStorage.removeItem('yugioh_user');
      // tokens used to be stored here by older versions
      localStorage.removeItem('yugioh_tokens');
      sessionStorage.removeItem('yugioh_tokens');
    } catch (e) { /* ignore */ }

    this.emit('user:change', null);
  }

  // Load the persisted (non-secret) user; the server session is verified afterwards via /auth/me
  loadPersistedSession() {
    try {
      const str = localStorage.getItem('yugioh_user') || sessionStorage.getItem('yugioh_user');
      if (str) {
        this.remember = !!localStorage.getItem('yugioh_user');
        this.user = JSON.parse(str);
        return true;
      }
    } catch (e) {
      console.error('Failed to parse persisted session:', e);
      this.clear();
    }
    return false;
  }

  // Cache management
  setCardsCache(cards) {
    this.cardsCache.clear();
    for (const card of cards) {
      this.cardsCache.set(card.id, card);
    }
  }
  
  getCard(cardId) {
    return this.cardsCache.get(cardId);
  }
  
  setDecksCache(decks) {
    this.decksCache = decks;
  }
  
  getDecksCache() {
    return this.decksCache;
  }
  
  invalidateDecksCache() {
    this.decksCache = null;
  }
  
  setShopCache(shop) {
    this.shopCache = shop;
  }
  
  getShopCache() {
    return this.shopCache;
  }
  
  invalidateShopCache() {
    this.shopCache = null;
  }
  
  setTitlesCache(titles) {
    this.titlesCache = titles;
  }
  
  getTitlesCache() {
    return this.titlesCache;
  }
  
  // Duel state
  setDuelState(duelState) {
    this.duelState = duelState;
    this.currentDuel = duelState.duelId;
    this.emit('duel:state', duelState);
  }
  
  getDuelState() {
    return this.duelState;
  }
  
  clearDuelState() {
    this.duelState = null;
    this.currentDuel = null;
    this.selectedCards.clear();
    this.emit('duel:end');
  }
  
  // Selection
  selectCard(instanceId) {
    this.selectedCards.add(instanceId);
    this.emit('selection:change', this.selectedCards);
  }
  
  deselectCard(instanceId) {
    this.selectedCards.delete(instanceId);
    this.emit('selection:change', this.selectedCards);
  }
  
  toggleCardSelection(instanceId) {
    if (this.selectedCards.has(instanceId)) {
      this.deselectCard(instanceId);
    } else {
      this.selectCard(instanceId);
    }
  }
  
  clearSelection() {
    this.selectedCards.clear();
    this.emit('selection:change', this.selectedCards);
  }
  
  getSelectedCards() {
    return Array.from(this.selectedCards);
  }
  
  // Drag and drop
  setDraggedCard(card) {
    this.draggedCard = card;
    this.emit('drag:start', card);
  }
  
  clearDraggedCard() {
    this.draggedCard = null;
    this.emit('drag:end');
  }
  
  getDraggedCard() {
    return this.draggedCard;
  }
  
  // Loading state
  setLoading(loading) {
    this.loading = loading;
    this.emit('loading:change', loading);
  }
  
  isLoading() {
    return this.loading;
  }
  
  // Toast management
  addToast(toast) {
    const id = Date.now() + Math.random();
    const newToast = { id, ...toast, timestamp: Date.now() };
    this.toasts.push(newToast);
    this.emit('toast:add', newToast);
    
    // Auto-remove after duration
    const duration = toast.duration || 5000;
    setTimeout(() => this.removeToast(id), duration);
    
    return id;
  }
  
  removeToast(id) {
    const index = this.toasts.findIndex(t => t.id === id);
    if (index !== -1) {
      this.toasts.splice(index, 1);
      this.emit('toast:remove', id);
    }
  }
  
  getToasts() {
    return this.toasts;
  }
  
  // Modal management
  openModal(modal) {
    const id = Date.now() + Math.random();
    const newModal = { id, ...modal };
    this.modals.push(newModal);
    this.emit('modal:open', newModal);
    return id;
  }
  
  closeModal(id) {
    const index = this.modals.findIndex(m => m.id === id);
    if (index !== -1) {
      this.modals.splice(index, 1);
      this.emit('modal:close', id);
    }
  }
  
  closeAllModals() {
    this.modals = [];
    this.emit('modal:close-all');
  }
  
  getModals() {
    return this.modals;
  }
  
  // Event system
  on(event, callback) {
    if (!this.listeners.has(event)) {
      this.listeners.set(event, new Set());
    }
    this.listeners.get(event).add(callback);
    
    // Return unsubscribe function
    return () => this.off(event, callback);
  }
  
  off(event, callback) {
    if (this.listeners.has(event)) {
      this.listeners.get(event).delete(callback);
    }
  }
  
  emit(event, data) {
    if (this.listeners.has(event)) {
      for (const callback of this.listeners.get(event)) {
        try {
          callback(data);
        } catch (e) {
          console.error(`Error in event listener for ${event}:`, e);
        }
      }
    }
  }
}

// Expose to window
window.State = State;
// ============================================
   // Yu-Gi-Oh! Duel Master - Main App Entry
   // ============================================

console.log('app.js module executing...');

// Global app instance
class App {
  constructor() {
    this.router = new window.Router();
    this.state = new window.State();
    this.i18n = new window.I18n(this);
    this.api = new window.API(this);
    this.auth = new window.Auth(this);
    this.ws = new window.WebSocketClient(this);
    this.social = new window.SocialStore(this);
    this.chat = new window.SocialView(this, this.social);
    this.ui = new window.UI(this);
    this.globalPanel = new window.GlobalPanel(this);
    this.deckBuilder = new window.DeckBuilder(this);
    this.shop = new window.Shop(this);
    this.duel = new window.Duel(this);
    this.lobby = new window.Lobby(this);
    this.learn = new window.Learn(this);
    this.profile = new window.Profile(this);
    this.history = new window.History(this);
    this.cards = new window.CardRenderer(this);
    this.sound = new window.SoundManager(this);
    // ids of the special (scripted) cards, used for the "Scripted Effect" badge
    this.scriptedCardIds = new Set((window.SCRIPTED_CARD_IDS || []).map(Number));
    this.initialized = false;
  }
  
  async init() {
    if (this.initialized) return;
    
    // Language before anything renders (also switches html dir to rtl when needed)
    this.i18n.init();

    // Show app immediately (flex keeps the sticky-footer shell intact)
    const appEl = document.getElementById('app');
    appEl?.removeAttribute('hidden');
    appEl.style.display = 'flex';
    
    // Show loading screen
    this.ui.showLoading('Initializing...');
    this.i18n.applyDOM();
    
    try {
      // Optional subsystems must never prevent the app from starting
      try { await this.sound.init(); } catch (e) { console.warn('Sound disabled:', e); }

      // Background music: browsers need a user gesture,
      // so arm it on the first interaction anywhere.
      const armMusic = () => {
        this.sound.startBackgroundMusic();
        document.removeEventListener('click', armMusic);
        document.removeEventListener('keydown', armMusic);
        document.removeEventListener('touchstart', armMusic);
      };
      document.addEventListener('click', armMusic, { once: false });
      document.addEventListener('keydown', armMusic, { once: false });
      document.addEventListener('touchstart', armMusic, { once: false });

      // Restore the session from cookies (silently refreshing an expired access token)
      const loggedIn = await this.auth.init();

      // Load the protobuf descriptor BEFORE the first route renders.
      // (Lobby.show used to call sendJoinLobby while this fetch was still in
      // flight -> "Protobuf not loaded. Call loadProtobuf() first." on every
      // fresh visit to #lobby.)
      try { await window.Protobuf.loadProtobuf(); }
      catch (e) { console.warn('Protobuf unavailable (live features degraded):', e.message); }

      // The real-time connection is not required to show the UI; it retries in the background.
      // Connecting after auth.init means the handshake already carries the session cookie.
      this.ws.connect().catch((e) => {
        console.warn('WebSocket not connected yet:', e.message);
        this.ws.scheduleReconnect();
      });

      this.setupRoutes();
      this.initialized = true;

      const hash = window.location.hash;
      if (loggedIn) {
        this.ui.updateUserDisplay(this.state.user);
        this.router.navigate(hash && hash !== '#login' && hash !== '#register' ? hash : '#lobby');
      } else {
        this.router.navigate(hash && /^#(login|register|invite\/)/.test(hash) ? hash : '#login');
      }
    } catch (error) {
      console.error('Failed to initialize app:', error);
      this.ui.showToast('error', this.i18n.t('toast.initFailed'));
    } finally {
      this.ui.hideLoading(); // used to be skipped on some error paths, leaving the loading screen up
    }
  }
  
  setupRoutes() {
    // Public routes
    this.router.addRoute('#login', () => this.auth.showLogin());
    this.router.addRoute('#register', () => this.auth.showLogin()); // one-form login replaces sign-up
    this.router.addRoute('#invite/:code', (params) => this.lobby.handleInvite(params.code));
    
    // Protected routes
    const protectedRoutes = [
      '#lobby',
      '#deck',
      '#deck/:id',
      '#shop',
      '#profile',
      '#profile/:id',
      '#history',
      '#learn',
      '#duel/:id',
      '#replay/:id',
    ];
    
    protectedRoutes.forEach(route => {
      this.router.addRoute(route, (params) => this.requireAuth(route, params));
    });
    
    // Default redirect
    this.router.setNotFoundHandler(() => {
      this.router.navigate(this.state.user ? '#lobby' : '#login');
    });
  }

  isScriptedCard(cardId) {
    if (!cardId || !this.scriptedCardIds?.size) return false;
    return this.scriptedCardIds.has(Number(cardId));
  }
  
  async requireAuth(route, params) {
    if (!this.state.user) {
      // Store intended route and redirect to login
      this.state.intendedRoute = route;
      this.state.intendedParams = params;
      this.router.navigate('#login');
      return;
    }
    
    // Route to appropriate handler
    await this.handleRoute(route, params);
  }
  
  async handleRoute(route, params) {
    document.body.classList.remove('auth-mode');
    if (!route.startsWith('#deck')) document.body.classList.remove('deck-editing');
    if (!route.startsWith('#lobby')) {
      this.chat?.destroy?.();
      this.social?.stop?.();
      document.body.classList.remove('social-chat-open');
    }
    this.ui.showLoading('Loading...');
    if (!route.startsWith('#duel')) { this.duel.hide?.(); this.learn.stopPractice(); }
    
    try {
      // Update active nav (top bar + bottom bar) and the duel focus mode UI
      this.updateActiveNav(route);
      this.ui.updateDuelFocus(route);
      this.i18n.applyDOM();
      
      // Play appropriate music for each page
      if (route.startsWith('#lobby')) {
        await this.lobby.show();
        this.sound.playMusic('lobby');
      } else if (route.startsWith('#deck')) {
        await this.deckBuilder.show(params.id);
        this.sound.playMusic('deck-builder');
      } else if (route.startsWith('#shop')) {
        await this.shop.show();
        this.sound.playMusic('shop');
      } else if (route.startsWith('#profile')) {
        await this.profile.show(params.id);
        this.sound.playMusic('lobby');
      } else if (route.startsWith('#history')) {
        await this.history.show();
        this.sound.playMusic('lobby');
      } else if (route.startsWith('#learn')) {
        await this.learn.show();
        this.sound.playMusic('lobby');
      } else if (route.startsWith('#duel')) {
        await this.duel.show(params.id);
        this.sound.playMusic('duel');
      } else if (route.startsWith('#replay')) {
        await this.duel.showReplay(params.id);
        this.sound.playMusic('duel');
      }
      // localized placeholders inside freshly rendered pages
      this.i18n.applyDOM();
      this.ui.refreshLiveStatus?.();
      // inline page modals must leave .main-content's stacking context
      // (on phones the fixed bottom bar otherwise covers them)
      this.ui.liftModalsToBody();
    } catch (error) {
      console.error('Route error:', error);
      this.ui.showToast('error', this.i18n.t('toast.pageFailed'));
    } finally {
      this.ui.hideLoading();
    }
  }
  
  updateActiveNav(route) {
    const baseRoute = route.split('/')[0];
    document.querySelectorAll('.nav-btn, .bottom-nav-btn').forEach(btn => {
      btn.classList.toggle('active', btn.dataset.route === baseRoute.replace('#', ''));
    });
  }
  
  // Called after successful login / register / guest login
  async onLogin() {
    // The socket was opened anonymously; reconnect in the BACKGROUND so the handshake carries
    // the new session cookie. Pages no longer wait for live PvP: the API falls back to HTTP.
    this.ws.connectAuthenticated()
      .then(() => { this.ws.sendJoinLobby(); this.app?.ui?.refreshLiveStatus?.(); })
      .catch((e) => {
        console.warn('Live socket unavailable, using HTTP API:', e?.message || e);
        this.ws.offline = true;
        this.ui.refreshLiveStatus?.();
      });

    this.ui.updateUserDisplay(this.state.user);
    this.sound.playMusic('lobby');

    const route = this.state.intendedRoute || '#lobby';
    this.state.intendedRoute = null;
    this.state.intendedParams = null;
    this.router.navigate(route);
  }

  // The refresh token is gone/expired: back to the login page
  handleSessionExpired() {
    if (!this.state.user) return;
    this.ui.showToast('warning', this.i18n.t('toast.sessionExpired'));
    this.onLogout();
  }

  // Called on logout
  onLogout() {
    document.body.classList.add('auth-mode');
    this.sound.stopMusic();
    this.learn?.stopPractice();
    this.duel?.clearLiveDuel();
    this.chat?.destroy?.();
    this.social?.reset?.();
    this.state.clear();
    this.ui.clearUserDisplay();
    this.ui.closeUserDropdown();
    this.ui.closeMobileMenu();
    this.ui.closeDuelFabSheet?.();
    this.ui.updateDuelFocus?.('');
    this.ws.disconnect();
    this.ws.connect().catch(() => {}); // anonymous socket again, so the next login can authenticate
    this.router.navigate('#login');
  }
  
  // Utility methods
  formatNumber(num) {
    if (num >= 1000000) return (num / 1000000).toFixed(1) + 'M';
    if (num >= 1000) return (num / 1000).toFixed(1) + 'K';
    return num.toString();
  }
  
  formatDate(dateString) {
    const date = new Date(dateString);
    return date.toLocaleDateString('en-US', {
      year: 'numeric',
      month: 'short',
      day: 'numeric',
      hour: '2-digit',
      minute: '2-digit',
    });
  }
  
  getCardImageUrl(card, size = 'normal') {
    if (!card) return '/assets/cards/back.png?v=2';
    
    if (window.DM_LITE) size = 'small'; // less memory and data
    const urls = {
      small: card.image_url_small,
      normal: card.image_url,
      cropped: card.image_url_cropped,
    };

    // Duel card instances only carry the card id; build the CDN url from it
    const id = card.id || card.cardId;
    if (!urls[size] && !card.image_url && id) {
      const folder = size === 'small' ? 'cards_small' : size === 'cropped' ? 'cards_cropped' : 'cards';
      return `${window.DM_IMG || '/card-images'}/${folder}/${id}.jpg`;
    }

    return urls[size] || card.image_url || '/assets/cards/back.png?v=2';
  }
  
  getRarityColor(rarity) {
    const colors = {
      1: 'var(--rarity-common)',
      2: 'var(--rarity-rare)',
      3: 'var(--rarity-super-rare)',
      4: 'var(--rarity-ultra-rare)',
      5: 'var(--rarity-secret-rare)',
    };
    return colors[rarity] || 'var(--color-text-muted)';
  }
  
  getTypeColor(type) {
    const colors = {
      'Monster': 'var(--type-monster)',
      'Spell Card': 'var(--type-spell)',
      'Trap Card': 'var(--type-trap)',
      'Fusion Monster': 'var(--type-fusion)',
      'Ritual Monster': 'var(--type-ritual)',
      'Synchro Monster': 'var(--type-synchro)',
      'XYZ Monster': 'var(--type-xyz)',
      'Link Monster': 'var(--type-link)',
      'Pendulum Monster': 'var(--type-pendulum)',
    };
    return colors[type] || 'var(--color-border)';
  }
  
  // Utility functions
  debounce(fn, delay) {
    let timeoutId;
    return (...args) => {
      clearTimeout(timeoutId);
      timeoutId = setTimeout(() => fn.apply(this, args), delay);
    };
  }
  
  throttle(fn, limit) {
    let inThrottle;
    return (...args) => {
      if (!inThrottle) {
        fn.apply(this, args);
        inThrottle = true;
        setTimeout(() => inThrottle = false, limit);
      }
    };
  }
}

// Expose to window
window.App = App;

// Initialize app when DOM is ready
document.addEventListener('DOMContentLoaded', async () => {
  const app = new window.App();
  await app.init();
  
  // Make app globally accessible for debugging
  window.app = app;
});

// Handle page visibility change
document.addEventListener('visibilitychange', () => {
  if (document.visibilityState === 'visible' && window.app?.ws) {
    window.app.ws.reconnect();
  }
});

// Handle online/offline
// Handle session expired / connection toasts in the active language
window.addEventListener('online', () => {
  if (window.app?.ws) {
    window.app.ws.reconnect();
  }
  window.app?.ui.showToast('success', window.app?.i18n?.t('toast.connRestored') || 'Connection restored');
});

window.addEventListener('offline', () => {
  window.app?.ui.showToast('warning', window.app?.i18n?.t('toast.offline') || 'You are offline.');
});

// Global error handler
window.addEventListener('error', (event) => {
  console.error('Global error:', event.error);
  // resource load failures / cross-origin "Script error." carry no error object - not worth a toast
  if (event.error && window.app?.ui) {
    window.app.ui.showToast('error', window.app.i18n?.t('toast.unexpectedError') || 'An unexpected error occurred');
  }
});

window.addEventListener('unhandledrejection', (event) => {
  console.error('Unhandled rejection:', event.reason);
  event.preventDefault();
});
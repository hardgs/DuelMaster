// ============================================
   // Shop - Card Shop UI
   // ============================================

console.log('shop.js module executing...');

class Shop {
  constructor(app) {
    this.app = app;
    this.shopItems = [];
    this.userInventory = [];
    this.userCoins = 0;
    this.selectedTab = 'packs';
  }

  t(key, params) {
    const value = this.app.i18n?.t ? this.app.i18n.t(key, params) : null;
    return value && value !== key ? value : key;
  }
  
  async show() {
    const t = (k, prm) => this.app.i18n.t(k, prm);
    const mainContent = document.getElementById('main-content');
    mainContent.innerHTML = this.getShopHTML();
    
    this.setupEventListeners();
    await this.loadShop();
  }
  
  getShopHTML() {
    return `
      <div class="shop-page">
        <div class="page-header">
          <h1 class="page-title">${t("shop.title")}</h1>
          <p class="page-subtitle">${t("shop.subtitle")}</p>
        </div>
        
        <div class="shop-layout">
          <!-- Coin Balance -->
          <div class="coin-balance-bar">
            <div class="coin-display-large">
              <i class="fa-solid fa-coins coin-icon" aria-hidden="true"></i>
              <span id="shop-coins">${this.app.formatNumber(this.userCoins)}</span>
              <span class="coin-label">${t("common.coins")}</span>
            </div>
            <button class="btn btn-outline btn-sm" id="daily-reward-btn">
              <i class="fa-solid fa-gift" aria-hidden="true"></i>
              Daily Reward
            </button>
          </div>
          
          <!-- Shop Tabs -->
          <div class="shop-tabs">
            <button class="tab-btn active" data-tab="packs">Packs</button>
            <button class="tab-btn" data-tab="cards">Single Cards</button>
            <button class="tab-btn" data-tab="titles">Titles</button>
          </div>
          
          <!-- Shop Content -->
          <div class="shop-content">
            <div class="shop-tab-panel active" id="packs-panel">
              <div class="pack-grid" id="pack-grid"></div>
            </div>
            
            <div class="shop-tab-panel" id="cards-panel">
              <div class="card-search-mini">
                <input type="text" id="shop-card-search" class="form-input" placeholder="${t("shop.searchPh")}">
              </div>
              <div class="card-grid" id="shop-card-grid"></div>
            </div>
            
            <div class="shop-tab-panel" id="coins-panel">
              <div class="coin-packages" id="coin-packages"></div>
            </div>
            
            <div class="shop-tab-panel" id="titles-panel">
              <div class="title-shop-grid" id="title-shop-grid"></div>
            </div>
          </div>
          
          <!-- Inventory Sidebar -->
          <aside class="inventory-sidebar" id="inventory-sidebar">
            <div class="sidebar-header">
              <h2>Your Collection</h2>
              <span class="collection-count" id="collection-count">0 cards</span>
            </div>
            <div class="inventory-filters">
              <input type="text" id="inventory-search" class="form-input" placeholder="${t("shop.searchOwnedPh")}">
            </div>
            <div class="inventory-grid" id="inventory-grid"></div>
          </aside>
        </div>
        
        <!-- Purchase Confirmation Modal -->
        <div class="modal-overlay" id="purchase-modal" style="display: none;">
          <div class="modal">
            <div class="modal-header">
              <h2 class="modal-title">${t("shop.confirmPurchase")}</h2>
              <button class="modal-close" aria-label="Close"><i class="fa-solid fa-xmark" aria-hidden="true"></i></button>
            </div>
            <div class="modal-body">
              <div id="purchase-details"></div>
            </div>
            <div class="modal-footer">
              <button class="btn btn-secondary" id="cancel-purchase">${t("common.cancel")}</button>
              <button class="btn btn-primary" id="confirm-purchase">${t("shop.buy")}</button>
            </div>
          </div>
        </div>
        
        <!-- Pack Opening Modal -->
        <div class="modal-overlay" id="pack-open-modal" style="display: none;">
          <div class="modal modal-lg">
            <div class="modal-header">
              <h2 class="modal-title">Pack Opening</h2>
              <button class="modal-close" aria-label="Close"><i class="fa-solid fa-xmark" aria-hidden="true"></i></button>
            </div>
            <div class="modal-body">
              <div class="pack-opening-animation" id="pack-animation">
                <img src="/assets/packs/opening.gif" alt="Opening pack..." class="pack-gif">
                <p class="opening-text">Opening pack...</p>
              </div>
              <div class="pack-results hidden" id="pack-results">
                <h3>You received:</h3>
                <div class="pack-cards" id="pack-cards"></div>
              </div>
            </div>
            <div class="modal-footer">
              <button class="btn btn-primary" id="close-pack-results">${t("common.ok")}</button>
            </div>
          </div>
        </div>
        
        <!-- Gift Modal -->
        <div class="modal-overlay" id="gift-modal" style="display: none;">
          <div class="modal">
            <div class="modal-header">
              <h2 class="modal-title">${t("shop.giftCard")}</h2>
              <button class="modal-close" aria-label="Close"><i class="fa-solid fa-xmark" aria-hidden="true"></i></button>
            </div>
            <div class="modal-body">
              <div class="form-group">
                <label for="gift-recipient" class="form-label">Recipient Username</label>
                <input type="text" id="gift-recipient" class="form-input" placeholder="${t("shop.recipientPh")}">
              </div>
              <div class="form-group">
                <label for="gift-message" class="form-label">Message (optional)</label>
                <textarea id="gift-message" class="form-input" rows="3" placeholder="${t("shop.messagePh")}"></textarea>
              </div>
            </div>
            <div class="modal-footer">
              <button class="btn btn-secondary" id="cancel-gift">${t("common.cancel")}</button>
              <button class="btn btn-primary" id="confirm-gift">Send Gift</button>
            </div>
          </div>
        </div>
      </div>
    `;
  }
  
  setupEventListeners() {
    // Tab switching
    document.querySelectorAll('.tab-btn[data-tab]')?.forEach(btn => {
      btn.addEventListener('click', () => this.switchTab(btn.dataset.tab));
    });
    
    // Daily reward
    document.getElementById('daily-reward-btn')?.addEventListener('click', () => this.claimDailyReward());
    
    // Purchase modal
    document.getElementById('cancel-purchase')?.addEventListener('click', () => this.closePurchaseModal());
    document.getElementById('purchase-modal')?.querySelector('.modal-close')?.addEventListener('click', () => this.closePurchaseModal());
    document.getElementById('purchase-modal')?.addEventListener('click', (e) => {
      if (e.target === e.currentTarget) this.closePurchaseModal();
    });
    document.getElementById('confirm-purchase')?.addEventListener('click', () => this.confirmPurchase());
    
    // Pack opening modal
    document.getElementById('close-pack-results')?.addEventListener('click', () => this.closePackModal());
    document.getElementById('pack-open-modal')?.querySelector('.modal-close')?.addEventListener('click', () => this.closePackModal());
    
    // Gift modal
    document.getElementById('cancel-gift')?.addEventListener('click', () => this.closeGiftModal());
    document.getElementById('gift-modal')?.querySelector('.modal-close')?.addEventListener('click', () => this.closeGiftModal());
    document.getElementById('gift-modal')?.addEventListener('click', (e) => {
      if (e.target === e.currentTarget) this.closeGiftModal();
    });
    document.getElementById('confirm-gift')?.addEventListener('click', () => this.confirmGift());
    
    // Inventory search
    document.getElementById('inventory-search')?.addEventListener('input', this.app.debounce((e) => {
      this.filterInventory(e.target.value);
    }, 300));
    
    // Shop card search
    document.getElementById('shop-card-search')?.addEventListener('input', this.app.debounce((e) => {
      this.searchShopCards(e.target.value);
    }, 300));
  }
  
  async loadShop() {
    try {
      const result = await this.app.api.getShop();
      if (result.success) {
        this.shopItems = result.items;
        this.userInventory = result.inventory;
        this.userCoins = result.coins;
        
        this.renderShop();
        this.renderInventory();
        this.updateCoinsDisplay();
      }
    } catch (error) {
      console.error('Load shop error:', error);
      this.app.ui.showToast('error', this.app.i18n.t('toast.pageFailed'));
    }
  }
  
  renderShop() {
    // Render packs
    this.renderTab('packs', this.shopItems.filter(i => i.type === 'pack'));
    
    // Render cards
    this.renderTab('cards', this.shopItems.filter(i => i.type === 'card'));
    
    // Render coins
    this.renderTab('coins', this.shopItems.filter(i => i.type === 'coins'));
    
    // Render titles
    this.renderTab('titles', this.shopItems.filter(i => i.type === 'title'));
  }
  
  renderTab(tab, items) {
    const container = document.getElementById(`${tab}-panel`);
    if (!container) return;
    
    const grid = container.querySelector('.pack-grid, .card-grid, .coin-packages, .title-shop-grid');
    if (!grid) return;
    
    if (items.length === 0) {
      grid.innerHTML = '<div class="empty-state"><p>No items available</p></div>';
      return;
    }
    
    if (tab === 'packs') {
      grid.innerHTML = items.map(item => this.renderPackItem(item)).join('');
    } else if (tab === 'cards') {
      grid.innerHTML = items.map(item => this.renderCardShopItem(item)).join('');
    } else if (tab === 'coins') {
      grid.innerHTML = items.map(item => this.renderCoinPackage(item)).join('');
    } else if (tab === 'titles') {
      grid.innerHTML = items.map(item => this.renderTitleShopItem(item)).join('');
    }
    
    // Add click handlers
    grid.querySelectorAll('.buy-btn').forEach(btn => {
      btn.addEventListener('click', () => this.openPurchaseModal(btn.dataset.itemId));
    });
  }
  
  renderPackItem(item) {
    const data = item.data ? JSON.parse(item.data) : {};
    const rewards = data.rewards || [];
    const cardCount = rewards.reduce((sum, r) => sum + (r.max_count || 0), 0);
    
    return `
      <div class="shop-item pack-item" data-item-id="${item.id}">
        <div class="shop-item-image">
          <img src="${item.image_url || '/assets/packs/default.svg'}" alt="${this.escapeHtml(item.name)}" loading="lazy" decoding="async" onerror="this.src='/assets/packs/default.svg'">
        </div>
        <div class="shop-item-info">
          <h3 class="shop-item-name">${this.escapeHtml(item.name)}</h3>
          <p class="shop-item-desc">${this.escapeHtml(item.description)}</p>
          <div class="shop-item-meta">
            <span class="pack-count">${cardCount} cards</span>
          </div>
          <div class="shop-item-price">
            <span class="price">${this.app.formatNumber(item.cost)} <i class="fa-solid fa-coins coin-icon-sm" aria-hidden="true"></i></span>
          </div>
        </div>
        <button class="btn btn-primary buy-btn" data-item-id="${item.id}">${t("shop.buy")}</button>
      </div>
    `;
  }
  
  renderCardShopItem(item) {
    const data = item.data ? JSON.parse(item.data) : {};
    const cardId = data.card_id;
    const card = this.shopItems.find(i => i.id === cardId); // This won't work for cards, need to fetch
    
    return `
      <div class="shop-item card-shop-item" data-item-id="${item.id}">
        <div class="shop-item-image">
          <img src="${item.image_url || '/assets/cards/back.png?v=2'}" alt="${this.escapeHtml(item.name)}" loading="lazy" decoding="async" onerror="this.src='/assets/cards/back.png?v=2'">
        </div>
        <div class="shop-item-info">
          <h3 class="shop-item-name">${this.escapeHtml(item.name)}</h3>
          <p class="shop-item-desc">${this.escapeHtml(item.description)}</p>
        </div>
        <div class="shop-item-price">
          <span class="price">${this.app.formatNumber(item.cost)} <i class="fa-solid fa-coins coin-icon-sm" aria-hidden="true"></i></span>
        </div>
        <button class="btn btn-primary buy-btn" data-item-id="${item.id}">${t("shop.buy")}</button>
      </div>
    `;
  }
  
  renderCoinPackage(item) {
    const data = item.data ? JSON.parse(item.data) : {};
    const amount = data.amount || 0;
    
    return `
      <div class="shop-item coin-package" data-item-id="${item.id}">
        <div class="shop-item-image coin-image">
          <i class="fa-solid fa-coins coin-svg" aria-hidden="true"></i>
        </div>
        <div class="shop-item-info">
          <h3 class="shop-item-name">${this.escapeHtml(item.name)}</h3>
          <p class="shop-item-desc">${this.escapeHtml(item.description)}</p>
          <div class="coin-amount">${this.app.formatNumber(amount)} Coins</div>
        </div>
        <div class="shop-item-price">
          <span class="price">${this.app.formatNumber(item.cost)} <i class="fa-solid fa-coins coin-icon-sm" aria-hidden="true"></i></span>
        </div>
        <button class="btn btn-primary buy-btn" data-item-id="${item.id}">${t("shop.buy")}</button>
      </div>
    `;
  }
  
  renderTitleShopItem(item) {
    const data = item.data ? JSON.parse(item.data) : {};
    const titleId = data.title_id;
    
    return `
      <div class="shop-item title-shop-item" data-item-id="${item.id}">
        <div class="shop-item-image title-image">
          <img src="${item.image_url || '/assets/titles/default.svg'}" alt="${this.escapeHtml(item.name)}" loading="lazy" decoding="async" onerror="this.src='/assets/titles/default.svg'">
        </div>
        <div class="shop-item-info">
          <h3 class="shop-item-name">${this.escapeHtml(item.name)}</h3>
          <p class="shop-item-desc">${this.escapeHtml(item.description)}</p>
        </div>
        <div class="shop-item-price">
          <span class="price">${this.app.formatNumber(item.cost)} <i class="fa-solid fa-coins coin-icon-sm" aria-hidden="true"></i></span>
        </div>
        <button class="btn btn-primary buy-btn" data-item-id="${item.id}">${t("shop.buy")}</button>
      </div>
    `;
  }
  
  renderInventory() {
    const container = document.getElementById('inventory-grid');
    const countEl = document.getElementById('collection-count');
    
    if (countEl) {
      const totalCards = this.userInventory.reduce((sum, item) => sum + item.count, 0);
      countEl.textContent = `${this.userInventory.length} unique (${totalCards} total)`;
    }
    
    if (!container) return;
    
    if (this.userInventory.length === 0) {
      container.innerHTML = '<div class="empty-state"><p>Your collection is empty</p></div>';
      return;
    }
    
    container.innerHTML = this.userInventory.map(item => `
      <div class="inventory-card" data-card-id="${item.card_id}" data-count="${item.count}">
        <img src="${this.app.getCardImageUrl(item, 'small')}" alt="${this.escapeHtml(item.name)}" loading="lazy" decoding="async" onerror="this.src='/assets/cards/back.png?v=2'">
        <div class="inventory-card-info">
          <span class="inventory-card-name">${this.escapeHtml(item.name)}</span>
          <span class="inventory-card-count">×${item.count}</span>
        </div>
        <button class="btn btn-ghost btn-sm gift-btn" data-card-id="${item.card_id}" title="${this.app.i18n.t('ui.gift')}" aria-label="${this.app.i18n.t('ui.gift')}"><i class="fa-solid fa-gift" aria-hidden="true"></i></button>
      </div>
    `).join('');
    
    // Add gift handlers
    container.querySelectorAll('.gift-btn').forEach(btn => {
      btn.addEventListener('click', (e) => {
        e.stopPropagation();
        this.openGiftModal(btn.dataset.cardId);
      });
    });
  }
  
  filterInventory(query) {
    const container = document.getElementById('inventory-grid');
    if (!container) return;
    
    const filtered = this.userInventory.filter(item => 
      item.name.toLowerCase().includes(query.toLowerCase())
    );
    
    container.innerHTML = filtered.map(item => `
      <div class="inventory-card" data-card-id="${item.card_id}" data-count="${item.count}">
        <img src="${this.app.getCardImageUrl(item, 'small')}" alt="${this.escapeHtml(item.name)}" loading="lazy" decoding="async" onerror="this.src='/assets/cards/back.png?v=2'">
        <div class="inventory-card-info">
          <span class="inventory-card-name">${this.escapeHtml(item.name)}</span>
          <span class="inventory-card-count">×${item.count}</span>
        </div>
        <button class="btn btn-ghost btn-sm gift-btn" data-card-id="${item.card_id}" title="${this.app.i18n.t('ui.gift')}" aria-label="${this.app.i18n.t('ui.gift')}"><i class="fa-solid fa-gift" aria-hidden="true"></i></button>
      </div>
    `).join('');
    
    container.querySelectorAll('.gift-btn').forEach(btn => {
      btn.addEventListener('click', (e) => {
        e.stopPropagation();
        this.openGiftModal(btn.dataset.cardId);
      });
    });
  }
  
  switchTab(tab) {
    this.selectedTab = tab;
    
    // Update tabs
    document.querySelectorAll('.shop-tabs .tab-btn').forEach(btn => {
      btn.classList.toggle('active', btn.dataset.tab === tab);
    });
    
    // Update panels
    document.querySelectorAll('.shop-tab-panel').forEach(panel => {
      panel.classList.toggle('active', panel.id === `${tab}-panel`);
    });
  }
  
  updateCoinsDisplay() {
    const coinsEl = document.getElementById('shop-coins');
    if (coinsEl) coinsEl.textContent = this.app.formatNumber(this.userCoins);
  }
  
  openPurchaseModal(itemId) {
    // data-item-id comes from the DOM as a string; ids in the DB are numbers
    const item = this.shopItems.find(i => String(i.id) === String(itemId));
    if (!item) return;
    
    this.currentPurchaseItem = item;
    
    const details = document.getElementById('purchase-details');
    details.innerHTML = `
      <div class="purchase-preview">
        <img src="${item.image_url || '/assets/shop/default.svg'}" alt="${this.escapeHtml(item.name)}" class="purchase-image">
        <div class="purchase-info">
          <h3>${this.escapeHtml(item.name)}</h3>
          <p>${this.escapeHtml(item.description)}</p>
        </div>
      </div>
      <div class="purchase-cost">
        <span>Cost: <strong>${this.app.formatNumber(item.cost)}</strong> Coins</span>
        <span>Your Coins: <strong>${this.app.formatNumber(this.userCoins)}</strong> Coins</span>
      </div>
      ${this.userCoins < item.cost ? '<p class="warning">Insufficient coins!</p>' : ''}
    `;
    
    document.getElementById('purchase-modal').style.display = 'flex';
    document.getElementById('confirm-purchase').disabled = this.userCoins < item.cost;
  }
  
  closePurchaseModal() {
    document.getElementById('purchase-modal').style.display = 'none';
    this.currentPurchaseItem = null;
  }
  
  async confirmPurchase() {
    if (!this.currentPurchaseItem) return;
    
    const btn = document.getElementById('confirm-purchase');
    btn.disabled = true;
    btn.textContent = this.app.i18n.t('ui.processing');
    
    try {
      const result = await this.app.api.buyItem(this.currentPurchaseItem.id, 1);
      
      if (result.success) {
        this.userCoins = result.coins;
        this.app.state.user.coins = result.coins;
        this.app.ui.updateUserDisplay(this.app.state.user);
        
        if (result.received_cards && result.received_cards.length > 0) {
          this.showPackOpening(result.received_cards);
        } else {
          this.app.ui.showToast('success', result.message || 'Purchase successful!');
        }
        
        this.loadShop();
      }
    } catch (error) {
      this.app.ui.showToast('error', error.message || 'Purchase failed');
    } finally {
      btn.disabled = false;
      btn.textContent = this.app.i18n.t('ui.purchase');
      this.closePurchaseModal();
    }
  }
  
  showPackOpening(cards) {
    const modal = document.getElementById('pack-open-modal');
    modal.style.display = 'flex';
    
    const animation = document.getElementById('pack-animation');
    const results = document.getElementById('pack-results');
    const cardsContainer = document.getElementById('pack-cards');
    
    animation.classList.remove('hidden');
    results.classList.add('hidden');
    
    // Show cards after animation
    setTimeout(() => {
      animation.classList.add('hidden');
      results.classList.remove('hidden');
      
      cardsContainer.innerHTML = cards.map(card => `
        <div class="pack-result-card">
          <img src="${this.app.getCardImageUrl(card, 'normal')}" alt="${this.escapeHtml(card.name)}" loading="lazy" decoding="async" onerror="this.src='/assets/cards/back.png?v=2'">
          <span class="pack-card-name">${this.escapeHtml(card.name)}</span>
        </div>
      `).join('');
    }, 2000);
  }
  
  closePackModal() {
    document.getElementById('pack-open-modal').style.display = 'none';
  }
  
  openGiftModal(cardId) {
    this.giftCardId = cardId;
    document.getElementById('gift-modal').style.display = 'flex';
    document.getElementById('gift-recipient').focus();
  }
  
  closeGiftModal() {
    document.getElementById('gift-modal').style.display = 'none';
    document.getElementById('gift-recipient').value = '';
    document.getElementById('gift-message').value = '';
    this.giftCardId = null;
  }
  
  async confirmGift() {
    const recipient = document.getElementById('gift-recipient').value.trim();
    const message = document.getElementById('gift-message').value.trim();
    
    if (!recipient) {
      this.app.ui.showToast('error', this.app.i18n.t('shop.enterRecipient'));
      return;
    }
    
    if (!this.giftCardId) return;
    
    const btn = document.getElementById('confirm-gift');
    btn.disabled = true;
    btn.textContent = this.app.i18n.t('ui.sending');
    
    try {
      const result = await this.app.api.giftCard(recipient, parseInt(this.giftCardId), message);
      
      if (result.success) {
        this.userCoins = result.coins;
        this.app.state.user.coins = result.coins;
        this.app.ui.updateUserDisplay(this.app.state.user);
        this.app.ui.showToast('success', result.message);
        this.loadShop();
        this.closeGiftModal();
      }
    } catch (error) {
      this.app.ui.showToast('error', error.message || 'Failed to send gift');
    } finally {
      btn.disabled = false;
      btn.textContent = this.app.i18n.t('ui.sendGift');
    }
  }
  
  async claimDailyReward() {
    try {
      const result = await this.app.api.claimDaily();
      if (result.success) {
        this.app.ui.showToast('success', `Daily reward claimed! +${result.amount} coins`);
        this.userCoins = result.coins;
        this.app.state.user.coins = result.coins;
        this.app.ui.updateUserDisplay(this.app.state.user);
        this.updateCoinsDisplay();
      }
    } catch (error) {
      this.app.ui.showToast('info', error.message || 'Failed to claim daily reward');
    }
  }
  
  searchShopCards(query) {
    // Filter shop cards
    const filtered = this.shopItems.filter(item => 
      item.type === 'card' && 
      item.name.toLowerCase().includes(query.toLowerCase())
    );
    
    const grid = document.getElementById('shop-card-grid');
    if (grid) {
      grid.innerHTML = filtered.map(item => this.renderCardShopItem(item)).join('');
      grid.querySelectorAll('.buy-btn').forEach(btn => {
        btn.addEventListener('click', () => this.openPurchaseModal(btn.dataset.itemId));
      });
    }
  }
  
  // WebSocket handlers
  handleBuyResponse(message) {
    if (message.success) {
      this.userCoins = message.coins;
      this.app.state.user.coins = message.coins;
      this.app.ui.updateUserDisplay(this.app.state.user);
      
      if (message.received_cards && message.received_cards.length > 0) {
        this.showPackOpening(message.received_cards);
      } else {
        this.app.ui.showToast('success', message.message || 'Purchase successful!');
      }
      
      this.loadShop();
    }
  }
  
  handleGiftResponse(message) {
    if (message.success) {
      this.userCoins = message.coins;
      this.app.state.user.coins = message.coins;
      this.app.ui.updateUserDisplay(this.app.state.user);
      this.app.ui.showToast('success', message.message);
      this.loadShop();
    }
  }
  
  handleShopUpdate(message) {
    this.shopItems = message.items;
    this.userInventory = message.inventory;
    this.userCoins = message.user_coins;
    this.renderShop();
    this.renderInventory();
  }
  
  escapeHtml(text) {
    if (!text) return '';
    const div = document.createElement('div');
    div.textContent = text;
    return div.innerHTML;
  }
}

// Expose to window
window.Shop = Shop;
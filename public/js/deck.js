// ============================================
// Deck Builder - Deck Management UI (v2)
// - Fixed: empty-deck-list crash, currentDeckId tracking, save routing,
//   owned-copy limits (inventory aware), mobile back navigation,
//   keyboard access, touch-friendly tap targets, localized strings.
// - New: live deck analysis panel (types / level curve / ATK-DEF / races),
//   search filters (level, ATK, owned-only), owned badges, sort.
// ============================================

class DeckBuilder {
  constructor(app) {
    this.app = app;
    this.currentDeckId = null;
    this.currentDeck = null;
    this.searchResults = [];
    this.selectedSection = 'main';
    this.pageSize = 60;
    this.lastQuery = '';
    this.lastPage = 0;
    this.inventory = new Map(); // cardId -> owned count
    this.ownedOnly = false;
    this.sortBy = 'name';
  }

  // ------------------------------------------------ i18n helper with English fallback
  t(key, fallback, params) {
    const v = this.app.i18n && this.app.i18n.t ? this.app.i18n.t(key, params) : null;
    if (v && v !== key) return v;
    if (fallback === undefined) return key;
    if (params && typeof fallback === 'string') {
      return fallback.replace(/\{(\w+)\}/g, (_, k) => params[k] !== undefined ? params[k] : `{${k}}`);
    }
    return fallback;
  }

  name(card) {
    return (this.app.i18n && this.app.i18n.cardName ? this.app.i18n.cardName(card) : null) || card.name || '';
  }

  async show(deckId = null) {
    this.currentDeckId = deckId || null;
    document.body.classList.remove('deck-editing');
    document.getElementById('db-peek')?.remove();

    const mainContent = document.getElementById('main-content');
    mainContent.innerHTML = this.getDeckBuilderHTML();
    this.setupEventListeners();

    // inventory only for the ownership badge and the "owned only" filter - deck building is free,
    // every card of the pool can be added regardless of owned copies
    try {
      const inv = await this.app.api.getInventory();
      const rows = inv.inventory || inv.data?.inventory || [];
      this.inventory = new Map(rows.map((r) => [Number(r.card_id), Number(r.count || 0)]));
      this.ownedRows = rows.filter((r) => r.count > 0).map((r) => ({ ...r, id: Number(r.card_id) }));
      this.ownedOnly = false;
      const box = document.getElementById('filter-owned');
      if (box) box.checked = false;
    } catch (e) {
      this.inventory = new Map();
    }

    if (deckId) {
      await this.loadDeck(deckId);
    } else {
      await this.loadDecks();
    }
    await this.loadAllCards();
  }

  getDeckBuilderHTML() {
    const t = (k, fb, prm) => this.t(k, fb, prm);
    return `
      <div class="db">
        <div class="page-header">
          <h1 class="page-title"><i class="fa-solid fa-layer-group" aria-hidden="true"></i> ${t('deck.title', 'Deck Builder')}</h1>
          <p class="page-subtitle">${t('deck.subtitle', 'Create and manage your duel decks')}</p>
        </div>

        <div class="db-main">
          <aside class="db-list deck-list-sidebar" id="deck-list-sidebar">
            <div class="sidebar-header">
              <h2><i class="fa-solid fa-album" aria-hidden="true"></i> ${t('deck.yourDecks', 'Your Decks')}</h2>
              <button class="btn btn-primary btn-sm" id="create-deck-btn" type="button">
                <i class="fa-solid fa-plus" aria-hidden="true"></i>
                ${t('deck.newDeck', 'New Deck')}
              </button>
            </div>
            <div class="deck-list" id="deck-list">
              <div class="loading-dots"><span></span><span></span><span></span></div>
            </div>
          </aside>

          <section class="db-deck" id="deck-editor" style="display:none;">
            <div class="db-top">
              <button class="btn btn-ghost btn-sm db-back" id="back-to-decks" type="button" aria-label="Back to decks"><i class="fa-solid fa-arrow-left"></i></button>
              <div class="db-name-wrap">
                <i class="fa-solid fa-pen-to-square" aria-hidden="true"></i>
                <input type="text" class="db-name" id="deck-name" maxlength="40" placeholder="${t('deck.deckName', 'Deck Name')}" />
              </div>
              <button class="btn btn-primary btn-sm" id="save-deck-btn" type="button"><i class="fa-solid fa-floppy-disk"></i> ${t('deck.save', 'Save')}</button>
            </div>
            <div class="db-meter"><i id="db-meter"></i></div>
            <div class="db-status">
              <div class="db-status-counts">
                <span class="db-chip main"><i class="fa-solid fa-layer-group" aria-hidden="true"></i> <b><span id="main-count">0</span>/40</b></span>
                <span class="db-chip extra"><i class="fa-solid fa-star" aria-hidden="true"></i> <b><span id="extra-count">0</span>/15</b></span>
                <span class="db-chip side"><i class="fa-solid fa-box-archive" aria-hidden="true"></i> <b><span id="side-count">0</span>/15</b></span>
              </div>
              <span id="db-need" class="db-need"></span>
              <button class="btn btn-ghost btn-sm" id="validate-deck-btn" type="button"><i class="fa-solid fa-circle-check" aria-hidden="true"></i> ${t('deck.validate', 'Validate')}</button>
            </div>
            <div class="db-tabs deck-section-tabs" role="tablist"><button class="tab-btn active" data-section="main" type="button">${t('deck.main', 'Main')} <span id="tab-main-count">0</span></button><button class="tab-btn" data-section="extra" type="button">${t('deck.extra', 'Extra')} <span id="tab-extra-count">0</span></button><button class="tab-btn" data-section="side" type="button">${t('deck.side', 'Side')} <span id="tab-side-count">0</span></button></div>
            
            <details class="db-analysis" id="analysis-details"><summary id="deck-quick"></summary><div class="deck-analysis" id="deck-analysis"></div></details>
            <div class="db-scroll">
              <div class="db-grid" id="main-deck-cards" data-section="main"></div>
              <div class="db-grid hidden" id="extra-deck-cards" data-section="extra"></div>
              <div class="db-grid hidden" id="side-deck-cards" data-section="side"></div>
            </div>
          </section>
          <aside class="db-lib" id="card-search-panel">
            <div class="db-panel-head">
              <h2><i class="fa-solid fa-magnifying-glass" aria-hidden="true"></i> ${t('deck.cardLibrary', 'Card Library')}</h2>
              <span class="db-panel-count" id="library-count"></span>
            </div>
            <div class="db-search-row">
              <div class="db-search-wrap">
                <i class="fa-solid fa-magnifying-glass" aria-hidden="true"></i>
                <input type="text" class="db-name" id="card-search" placeholder="${t('deck.searchPh', 'Search cards...')}" />
              </div>
              <label class="db-check"><input type="checkbox" id="filter-owned" /> <span>${t('deck.ownedOnly', 'Owned only')}</span></label>
            </div>
            <details class="db-filters"><summary><i class="fa-solid fa-sliders" aria-hidden="true"></i> ${t('deck.filters', 'Filters and sort')}</summary><div class="db-row"><select class="filter-select" id="type-filter">
                  <option value="">${t('deck.allTypes', 'All Types')}</option>
                  <option value="Monster">${t('deck.typeMonster', 'Monster')}</option>
                  <option value="Spell">${t('deck.typeSpell', 'Spell')}</option>
                  <option value="Trap">${t('deck.typeTrap', 'Trap')}</option>
                </select>
                <select class="filter-select" id="attribute-filter">
                  <option value="">${t('deck.allAttributes', 'All Attributes')}</option>
                  <option value="DARK">${t('deck.attrDARK', 'DARK')}</option>
                  <option value="LIGHT">${t('deck.attrLIGHT', 'LIGHT')}</option>
                  <option value="WATER">${t('deck.attrWATER', 'WATER')}</option>
                  <option value="FIRE">${t('deck.attrFIRE', 'FIRE')}</option>
                  <option value="EARTH">${t('deck.attrEARTH', 'EARTH')}</option>
                  <option value="WIND">${t('deck.attrWIND', 'WIND')}</option>
                  <option value="DIVINE">${t('deck.attrDIVINE', 'DIVINE')}</option>
                </select>
              <label class="filter-num" title="Level">
                  <span>LV</span>
                  <input type="number" inputmode="numeric" min="0" max="13" id="filter-min-level" placeholder="0" />
                  <span class="dash">–</span>
                  <input type="number" inputmode="numeric" min="0" max="13" id="filter-max-level" placeholder="13" />
                </label>
                <label class="filter-num" title="ATK">
                  <span>ATK</span>
                  <input type="number" inputmode="numeric" min="0" max="9999" step="100" id="filter-min-atk" placeholder="0" />
                  <span class="dash">–</span>
                  <input type="number" inputmode="numeric" min="0" max="9999" step="100" id="filter-max-atk" placeholder="9999" />
                </label>
                <select class="filter-select" id="sort-by">
                  <option value="name">${t('deck.sortName', 'Sort: Name')}</option>
                  <option value="atk_desc">${t('deck.sortAtk', 'Sort: ATK ↓')}</option>
                  <option value="level_asc">${t('deck.sortLevel', 'Sort: Level ↑')}</option>
                </select>
              </div></details>
            <div class="db-scroll"><div class="db-grid" id="card-results"></div></div>
            <div class="db-row db-pages" id="search-pagination">
              <button class="btn btn-secondary btn-sm" id="prev-page" type="button" disabled>${t('deck.prev', 'Prev')}</button>
              <span id="page-info"></span>
              <button class="btn btn-secondary btn-sm" id="next-page" type="button" disabled>${t('deck.next', 'Next')}</button>
            </div>
          </aside>
        </div>

        <nav class="db-nav">
          <button type="button" data-mtab="deck" class="active"><i class="fa-solid fa-layer-group" aria-hidden="true"></i> ${t('deck.tabDeck', 'My Deck')} <span id="nav-count"></span></button>
          <button type="button" data-mtab="add"><i class="fa-solid fa-magnifying-glass" aria-hidden="true"></i> ${t('deck.cardLibrary', 'Card Library')}</button>
        </nav>

        <!-- Create Deck Modal -->
        <div class="modal-overlay" id="create-deck-modal" style="display:none;">
          <div class="modal">
            <div class="modal-header">
              <h3>${t('deck.newDeck', 'New Deck')}</h3>
              <button class="modal-close" id="close-create-deck" type="button" aria-label="Close"><i class="fa-solid fa-xmark" aria-hidden="true"></i></button>
            </div>
            <form id="create-deck-form">
              <div class="form-group">
                <label for="new-deck-name">${t('deck.deckName', 'Deck Name')}</label>
                <input type="text" id="new-deck-name" maxlength="40" required placeholder="${t('deck.deckNamePh', 'My Awesome Deck')}" />
              </div>
              <div class="form-group">
                <label for="new-deck-desc">${t('deck.deckDescLabel', 'Description')}</label>
                <textarea id="new-deck-desc" rows="3" placeholder="${t('deck.deckDescPh', 'Deck description...')}"></textarea>
              </div>
              <div class="modal-footer">
                <button type="button" class="btn btn-secondary" id="cancel-create-deck">${t('common.cancel', 'Cancel')}</button>
                <button type="submit" class="btn btn-primary">${t('deck.create', 'Create')}</button>
              </div>
            </form>
          </div>
        </div>
      </div>
    `;
  }

  setupEventListeners() {
    // create deck modal
    document.getElementById('create-deck-btn')?.addEventListener('click', () => this.openCreateDeckModal());
    document.getElementById('close-create-deck')?.addEventListener('click', () => this.closeCreateDeckModal());
    document.getElementById('cancel-create-deck')?.addEventListener('click', () => this.closeCreateDeckModal());
    document.getElementById('create-deck-modal')?.addEventListener('click', (e) => {
      if (e.target.id === 'create-deck-modal') this.closeCreateDeckModal();
    });
    document.getElementById('create-deck-form')?.addEventListener('submit', (e) => { e.preventDefault(); this.createDeck(); });

    // deck name
    document.getElementById('deck-name')?.addEventListener('input', (e) => {
      if (this.currentDeck) this.currentDeck.name = e.target.value.slice(0, 40);
    });

    // section tabs
    document.querySelectorAll('.deck-section-tabs .tab-btn').forEach((btn) => {
      btn.addEventListener('click', () => this.switchSection(btn.dataset.section));
    });

    // phone view switch (My Deck / Add Cards)
    document.querySelectorAll('.db-nav button').forEach((btn) => {
      btn.addEventListener('click', () => this.setMobileTab(btn.dataset.mtab));
    });

    // header actions
    document.getElementById('save-deck-btn')?.addEventListener('click', () => this.saveDeck());
    document.getElementById('validate-deck-btn')?.addEventListener('click', () => this.validateDeck());
    document.getElementById('back-to-decks')?.addEventListener('click', async () => {
      if (this.dirty) { await this.saveDeck(); if (this.dirty) { this.dirty = false; return; } }
      this.closeEditor();
      this.loadDecks();
    });

    // search
    const searchInput = document.getElementById('card-search');
    searchInput?.addEventListener('input', this.app.debounce((e) => this.searchCards(e.target.value, 0), 300));
    document.getElementById('type-filter')?.addEventListener('change', () => this.searchCards(searchInput.value, 0));
    document.getElementById('attribute-filter')?.addEventListener('change', () => this.searchCards(searchInput.value, 0));
    for (const id of ['filter-min-level', 'filter-max-level', 'filter-min-atk', 'filter-max-atk']) {
      document.getElementById(id)?.addEventListener('input', this.app.debounce(() => this.searchCards(searchInput.value, 0), 350));
    }
    document.getElementById('filter-owned')?.addEventListener('change', (e) => {
      this.ownedOnly = e.target.checked;
      this.searchCards(searchInput.value, 0);
    });
    document.getElementById('sort-by')?.addEventListener('change', (e) => {
      this.sortBy = e.target.value;
      this.searchCards(searchInput.value, 0);
    });
    document.getElementById('prev-page')?.addEventListener('click', () => this.changePage(-1));
    document.getElementById('next-page')?.addEventListener('click', () => this.changePage(1));

    this.setupDragAndDrop();
  }

  async loadDecks() {
    try {
      const response = await this.app.api.getDecks();
      const decks = response.decks || response.data?.decks || [];
      this.renderDeckList(decks);
    } catch (error) {
      console.error('Deck load failed:', error?.message || error);
      const list = document.getElementById('deck-list');
      if (list) list.innerHTML = `<div class="empty-state">${this.escapeHtml(error.message || 'Failed to load decks')}</div>`;
    }
  }

  renderDeckList(decks) {
    const container = document.getElementById('deck-list');
    const t = (k, fb, prm) => this.t(k, fb, prm);
    this.decks = decks;
    if (!decks.length) {
      container.innerHTML = `
        <div class="empty-state">
          <i class="fa-solid fa-layer-group empty-state-icon" aria-hidden="true"></i>
          <h3 class="empty-state-title">${t('deck.noDecks', 'No Decks Yet')}</h3>
          <p class="empty-state-message">${t('deck.noDecksHint', 'Create your first deck to start dueling!')}</p>
          <button class="btn btn-primary" id="empty-create-btn" type="button"><i class="fa-solid fa-plus" aria-hidden="true"></i> ${t('deck.newDeck', 'New Deck')}</button>
        </div>`;
      document.getElementById('empty-create-btn')?.addEventListener('click', () => this.openCreateDeckModal());
      return;
    }
    container.innerHTML = decks.map((deck) => {
      const main = Number(deck.main_count || 0), extra = Number(deck.extra_count || 0), side = Number(deck.side_count || 0);
      const pct = Math.min(100, Math.round((main / 40) * 100));
      const state = main > 60 ? 'over' : main >= 40 ? 'ok' : '';
      return `
      <div class="deck-item ${this.currentDeckId === deck.id ? 'active' : ''} ${deck.is_active ? 'is-active-deck' : ''}" data-deck-id="${deck.id}" role="button" tabindex="0" aria-label="${this.escapeHtml(deck.name || '')}">
        <div class="deck-item-cover" aria-hidden="true">
          <i class="fa-solid fa-layer-group"></i>
          <span class="deck-item-cover-count">${main}</span>
        </div>
        <div class="deck-item-info">
          <div class="deck-item-name">${this.escapeHtml(deck.name || `Deck #${deck.id}`)}
            ${deck.is_active ? `<span class="deck-active-pill"><i class="fa-solid fa-circle-check" aria-hidden="true"></i> ${t('deck.active', 'Active')}</span>` : ''}
          </div>
          ${deck.description ? `<div class="deck-item-desc">${this.escapeHtml(deck.description)}</div>` : ''}
          <div class="deck-item-stats">
            <span title="Main deck"><i class="fa-solid fa-layer-group" aria-hidden="true"></i> ${main}/40</span>
            <span title="Extra deck"><i class="fa-solid fa-star" aria-hidden="true"></i> ${extra}</span>
            <span title="Side deck"><i class="fa-solid fa-box-archive" aria-hidden="true"></i> ${side}</span>
          </div>
          <div class="deck-item-meter"><i class="${state}" style="width:${pct}%"></i></div>
        </div>
        <div class="deck-item-actions">
          ${!deck.is_active && this.app.api.activateDeck ? `<button class="btn-icon deck-active-btn" data-deck-id="${deck.id}" type="button" aria-label="Set active" title="Set active"><i class="fa-solid fa-circle-check" aria-hidden="true"></i></button>` : ''}
          <button class="btn-icon deck-edit-btn" data-deck-id="${deck.id}" type="button" aria-label="Edit deck" title="Edit"><i class="fa-solid fa-pen" aria-hidden="true"></i></button>
          <button class="btn-icon deck-delete-btn" data-deck-id="${deck.id}" type="button" aria-label="Delete deck" title="Delete"><i class="fa-solid fa-trash" aria-hidden="true"></i></button>
        </div>
      </div>`;
    }).join('');

    container.querySelectorAll('.deck-item').forEach((el) => {
      const open = () => this.loadDeck(el.dataset.deckId);
      el.addEventListener('click', open);
      el.addEventListener('keydown', (e) => { if (e.key === 'Enter' || e.key === ' ') { e.preventDefault(); open(); } });
    });
    container.querySelectorAll('.deck-delete-btn').forEach((btn) => {
      btn.addEventListener('click', (e) => { e.stopPropagation(); this.deleteDeck(btn.dataset.deckId); });
    });
    container.querySelectorAll('.deck-edit-btn').forEach((btn) => {
      btn.addEventListener('click', (e) => { e.stopPropagation(); this.loadDeck(btn.dataset.deckId); });
    });
    container.querySelectorAll('.deck-active-btn').forEach((btn) => {
      btn.addEventListener('click', async (e) => {
        e.stopPropagation();
        try {
          await this.app.api.activateDeck(btn.dataset.deckId);
          this.app.ui?.showToast('success', 'Deck', t('deck.activated', 'Deck set as active'));
          this.loadDecks();
        } catch (err) {
          this.app.ui?.showToast('error', 'Deck', err.message || 'Failed');
        }
      });
    });
  }

  closeEditor() {
    document.body.classList.remove('deck-editing');
    document.getElementById('db-peek')?.remove();
    const editor = document.getElementById('deck-editor');
    if (editor) editor.style.display = 'none';
    document.getElementById('deck-list-sidebar')?.classList.remove('collapsed');
    document.querySelector('.db')?.classList.remove('mobile-add', 'editing');
  }

  async loadDeck(deckId) {
    try {
      const response = await this.app.api.getDeck(deckId);
      const deck = response.deck || response.data?.deck;
      if (!deck) throw new Error(this.t('deck.notFound', 'Deck not found'));
      this.currentDeck = deck;
      this.currentDeckId = deck.id;

      // normalize flat rows into usable card objects
      const norm = (rows) => (rows || []).map((row) => {
        const card = row.card || { ...row, id: row.card_id };
        return { card_id: Number(card.id || row.card_id), count: Number(row.count || 1), card };
      });
      deck.main = norm(deck.main);
      deck.extra = norm(deck.extra);
      deck.side = norm(deck.side);

      const nameInput = document.getElementById('deck-name');
      if (nameInput) nameInput.value = deck.name || '';

      this.renderDeckEditor();
      this.setDirty(false);
      this.loadDecks(); // refresh active highlight
    } catch (error) {
      if (this.app.ui) this.app.ui.showToast('error', 'Deck', error.message || 'Failed to load deck');
    }
  }

  renderDeckEditor() {
    const editor = document.getElementById('deck-editor');
    editor.style.display = 'flex';
    editor.classList.add('editor-open');
    // the editor has its own back button -> the deck list is never needed alongside it
    document.getElementById('deck-list-sidebar')?.classList.add('collapsed');
    document.querySelector('.db-main')?.classList.add('editor-open');
    document.querySelector('.db')?.classList.add('editing');
    document.body.classList.add('deck-editing');

    this.setMobileTab('deck'); // phones always land on "My Deck"
    this.renderDeckSection('main');
    this.renderDeckSection('extra');
    this.renderDeckSection('side');
    this.switchSection(this.selectedSection || 'main');
    this.updateDeckStats();
    this.renderAnalysis();
  }

  // phone-only view switch: "My Deck" shows the deck grid, "Add Cards" shows the browser
  setMobileTab(tab) {
    this.mobileTab = tab;
    const page = document.querySelector('.db');
    page?.classList.toggle('mobile-add', tab === 'add');
    document.querySelectorAll('.db-nav button').forEach((b) => {
      const on = b.dataset.mtab === tab;
      b.classList.toggle('active', on);
      b.setAttribute('aria-selected', on ? 'true' : 'false');
    });
    // Start the newly shown panel at the top.
    const panel = document.getElementById(tab === 'add' ? 'card-search-panel' : 'deck-editor');
    panel?.querySelector('.db-scroll')?.scrollTo({ top: 0 });
  }

  renderDeckSection(section) {
    this.peek();
    const container = document.getElementById(`${section}-deck-cards`);
    if (!container || !this.currentDeck) return;
    const list = this.currentDeck[section] || [];
    if (!list.length) {
      container.innerHTML = `<div class="deck-section-empty">${this.t('deck.sectionEmpty', 'No cards yet. Tap a card in the card list to add it.')}</div>`;
      return;
    }
    container.innerHTML = list.map((item) => this.cardTile(item.card || {}, item.card_id, `<span class="db-count">×${item.count}</span>`, 'db-tile')).join('');
    container.querySelectorAll('.db-card').forEach((tile, i) => {
      const { card_id: id, card } = list[i];
      this.bindTile(tile, card, () => this.removeCardFromDeck(id, section, card), { cardId: id, source: section });
    });
  }

  cardTile(card, id, badge, cls) {
    const nm = this.escapeHtml(this.name(card));
    return `<div class="db-card ${cls}" data-card-id="${id}" role="button" tabindex="0" aria-label="${nm}" title="${nm}" draggable="true">
      ${new CardFace(card, this.app.i18n).html()}${badge}
      <button class="db-minus" type="button" aria-label="Remove one"><i class="fa-solid fa-minus" aria-hidden="true"></i></button>${cls === 'db-tile' ? '<button class="db-plus" type="button" aria-label="Add one"><i class="fa-solid fa-plus" aria-hidden="true"></i></button>' : ''}
<button class="db-info" type="button" aria-label="${this.t('deck.info', 'Card details')}"><i class="fa-solid fa-circle-info" aria-hidden="true"></i></button></div>`;
  }

  // tap = add / remove, "i" = read the card, drag = move between sections
  // In the deck: tap reads, + and − change the count. In the card list: tap adds.
  bindTile(tile, card, action, drag) {
    const { cardId, source } = drag;
    const read = () => { this.peek(); this.app.ui?.showCardDetails(card); };
    const tap = source ? read : action;
    const on = (sel, fn) => tile.querySelector(sel)?.addEventListener('click', (e) => { e.stopPropagation(); fn(); });
    tile.addEventListener('click', tap);
    tile.addEventListener('keydown', (e) => { if (e.target === tile && (e.key === 'Enter' || e.key === ' ')) { e.preventDefault(); tap(); } });
    on('.db-info', read);
    on('.db-minus', source ? action : () => this.removeOne(cardId, card));
    on('.db-plus', () => this.addCardToDeck(cardId, source, card));
    // right-click removes one on PC; long press reads on touch screens
    let pointer = 'mouse';
    tile.addEventListener('pointerdown', (e) => { pointer = e.pointerType; });
    tile.addEventListener('contextmenu', (e) => { e.preventDefault(); if (pointer === 'mouse') this.removeOne(cardId, card); else read(); });
    tile.addEventListener('pointerenter', (e) => { if (e.pointerType === 'mouse') this.peek(card, tile); });
    tile.addEventListener('pointerleave', () => this.peek());
    tile.addEventListener('dragstart', (e) => { this.peek(); e.dataTransfer.setData('text/plain', JSON.stringify(drag)); });
  }

  removeOne(cardId, card) {
    const section = [this.selectedSection || 'main', 'main', 'extra', 'side']
      .find((s) => this.currentDeck?.[s]?.some((i) => Number(i.card_id) === Number(cardId)));
    if (section) this.removeCardFromDeck(cardId, section, card);
  }

  // Big card preview for mouse users, on the side away from the pointer
  peek(card, tile) {
    let box = document.getElementById('db-peek');
    if (!tile) { if (box) box.hidden = true; return; }
    if (!box) {
      box = document.createElement('div');
      box.id = 'db-peek';
      document.querySelector('.db')?.appendChild(box);
    }
    const desc = this.app.i18n?.cardDesc?.(card) || card.desc || '';
    box.innerHTML = `${new CardFace(card, this.app.i18n).html(true)}<p dir="auto">${this.escapeHtml(desc)}</p>`;
    box.classList.toggle('left', tile.getBoundingClientRect().left > window.innerWidth / 2);
    box.hidden = false;
  }

  markLibrary() {
    document.querySelectorAll('#card-results .db-card').forEach((el) => {
      const n = this.usedCopies(Number(el.dataset.cardId));
      el.querySelector('.db-in').innerHTML = n ? `<i class="fa-solid fa-check" aria-hidden="true"></i> ${n}` : '';
      el.classList.toggle('picked', n > 0);
    });
  }

  setupDeckDragAndDrop(container, section) {
    if (!container) return;
    container.addEventListener('dragover', (e) => { e.preventDefault(); container.classList.add('drag-over'); });
    container.addEventListener('dragleave', () => container.classList.remove('drag-over'));
    container.addEventListener('drop', (e) => {
      e.preventDefault();
      container.classList.remove('drag-over');
      try {
        const data = JSON.parse(e.dataTransfer.getData('text/plain') || '{}');
        if (!data.cardId) return;
        if (data.source && data.source !== section) {
          // move between sections
          this.removeCardFromDeck(data.cardId, data.source, null, true);
          this.addCardToDeck(data.cardId, section, null, true);
        } else if (!data.source) {
          this.addCardToDeck(data.cardId, section);
        }
      } catch (_) { /* ignore malformed payloads */ }
    });
  }

  setupDragAndDrop() {
    for (const section of ['main', 'extra', 'side']) {
      this.setupDeckDragAndDrop(document.getElementById(`${section}-deck-cards`), section);
    }
  }

  switchSection(section) {
    this.selectedSection = section;
    document.querySelectorAll('.deck-section-tabs .tab-btn').forEach((btn) => {
      btn.classList.toggle('active', btn.dataset.section === section);
    });
    for (const sec of ['main', 'extra', 'side']) {
      document.getElementById(`${sec}-deck-cards`)?.classList.toggle('hidden', sec !== section);
    }
  }

  async loadAllCards() {
    await this.searchCards('', 0);
  }

  async searchCards(query, page = 0) {
    this.lastQuery = query;
    this.lastPage = page;
    if (this.ownedOnly && this.ownedRows?.length) { this.searchOwned(query, page); return; }
    const results = document.getElementById('card-results');
    if (!results) return;
    results.innerHTML = '<div class="loading-dots"><span></span><span></span><span></span></div>';
    try {
      const params = {
        q: query || '',
        type: document.getElementById('type-filter')?.value || '',
        attribute: document.getElementById('attribute-filter')?.value || '',
        minLevel: document.getElementById('filter-min-level')?.value || '',
        maxLevel: document.getElementById('filter-max-level')?.value || '',
        minAtk: document.getElementById('filter-min-atk')?.value || '',
        maxAtk: document.getElementById('filter-max-atk')?.value || '',
        limit: this.pageSize,
        offset: page * this.pageSize,
        lang: this.app.i18n?.lang || 'en', // fa / ar: the server also searches the translated card names
      };
      const response = await this.app.api.searchCards(params);
      this.searchResults = response.cards || response.data?.cards || [];
      this.totalResults = response.total ?? response.data?.total ?? this.searchResults.length;
      const libCount = document.getElementById('library-count');
      if (libCount) libCount.textContent = `${this.totalResults}`;
      this.applyClientFilters();
    } catch (error) {
      results.innerHTML = `<div class="empty-state">${this.escapeHtml(this.t('deck.searchFailed', error.message || 'Search failed'))}</div>`;
    }
  }

  applyClientFilters() {
    let cards = [...this.searchResults];
    if (this.ownedOnly) cards = cards.filter((c) => (this.inventory.get(Number(c.id)) || 0) > 0);
    const by = this.sortBy;
    cards.sort((a, b) => {
      if (by === 'atk_desc') return Number(b.atk || 0) - Number(a.atk || 0);
      if (by === 'level_asc') return Number(a.level || 0) - Number(b.level || 0);
      return String(a.name || '').localeCompare(String(b.name || ''));
    });
    this.renderCardResults(cards);
    this.updatePagination(this.totalResults || 0);
  }

  ownedBadge(cardId) {
    const owned = this.inventory.get(Number(cardId)) || 0;
    if (!owned) return '';
    return `<span class="owned-badge" title="Owned">${owned}×</span>`;
  }

  renderCardResults(cards) {
    const container = document.getElementById('card-results');
    if (!cards.length) {
      container.innerHTML = `<div class="empty-state">${this.t('deck.noResults', 'No cards found')}</div>`;
      return;
    }
    container.innerHTML = cards.map((card) => this.cardTile(card, card.id, `<span class="db-in"></span>${this.ownedBadge(card.id)}`,
      '')).join('');
    container.querySelectorAll('.db-card').forEach((tile, i) => {
      const card = cards[i];
      this.bindTile(tile, card, () => this.addCardToDeck(card.id, this.selectedSection || 'main', card), { cardId: Number(card.id), source: null });
    });
    this.markLibrary();
  }

  // "Owned only" filters your whole collection, so no page is half empty
  searchOwned(query, page) {
    const v = (id) => document.getElementById(id)?.value || '';
    const norm = (s) => (window.I18n?.normalizeName ? window.I18n.normalizeName(s) : String(s || '').toLowerCase()); // Persian/Arabic spelling variants
    const q = norm(query), type = v('type-filter'), att = v('attribute-filter');
    const within = (x, lo, hi) => (v(lo) === '' || Number(x || 0) >= Number(v(lo))) && (v(hi) === '' || Number(x || 0) <= Number(v(hi)));
    const all = this.ownedRows.filter((c) => (!q || norm(`${c.name} ${this.name(c)}`).includes(q))
      && (!type || String(c.type || '').includes(type)) && (!att || c.attribute === att)
      && within(c.level, 'filter-min-level', 'filter-max-level') && within(c.atk, 'filter-min-atk', 'filter-max-atk'));
    if (this.sortBy === 'atk_desc') all.sort((a, b) => Number(b.atk || 0) - Number(a.atk || 0));
    if (this.sortBy === 'level_asc') all.sort((a, b) => Number(a.level || 0) - Number(b.level || 0));
    this.totalResults = all.length;
    this.searchResults = all.slice(page * this.pageSize, (page + 1) * this.pageSize);
    this.applyClientFilters();
  }

  updatePagination(total) {
    const pageInfo = document.getElementById('page-info');
    const prevBtn = document.getElementById('prev-page');
    const nextBtn = document.getElementById('next-page');
    if (!pageInfo) return;
    const start = total === 0 ? 0 : this.lastPage * this.pageSize + 1;
    const end = Math.min(total, (this.lastPage + 1) * this.pageSize);
    pageInfo.textContent = this.t('deck.pageRange', '{start}–{end} of {total}', { start, end, total });
    if (prevBtn) prevBtn.disabled = this.lastPage === 0;
    if (nextBtn) nextBtn.disabled = end >= total;
  }

  changePage(delta) {
    this.searchCards(this.lastQuery, Math.max(0, this.lastPage + delta));
  }

  // ------------------------------------------------ deck editing
  isExtraDeckCard(card) {
    return !!card && ['fusion', 'synchro', 'xyz', 'link'].includes(String(card.frameType || '').toLowerCase());
  }

  ownedCount(cardId) {
    return this.inventory.get(Number(cardId)) || 0;
  }

  usedCopies(cardId) {
    if (!this.currentDeck) return 0;
    let used = 0;
    for (const sec of ['main', 'extra', 'side']) {
      for (const it of this.currentDeck[sec] || []) {
        if (Number(it.card_id) === Number(cardId)) used += it.count;
      }
    }
    return used;
  }

  setDirty(on) {
    this.dirty = on;
    document.getElementById('save-deck-btn')?.classList.toggle('db-dirty', on);
  }

  updateDeckStats() {
    const inMain = (this.currentDeck?.main || []).reduce((n, i) => n + i.count, 0);
    const navCount = document.getElementById('nav-count');
    if (navCount) navCount.textContent = `${inMain}/40`;
    this.markLibrary();
    if (!this.currentDeck) return;
    const main = (this.currentDeck.main || []).reduce((s, i) => s + i.count, 0);
    const extra = (this.currentDeck.extra || []).reduce((s, i) => s + i.count, 0);
    const side = (this.currentDeck.side || []).reduce((s, i) => s + i.count, 0);
    const set = (id, v) => { const el = document.getElementById(id); if (el) el.textContent = v; };
    set('main-count', main); set('extra-count', extra); set('side-count', side);
    set('tab-main-count', main); set('tab-extra-count', extra); set('tab-side-count', side);
    const meter = document.getElementById('db-meter');
    if (meter) { meter.style.width = `${Math.min(100, main * 2.5)}%`; meter.className = main > 60 ? 'over' : main >= 40 ? 'ok' : ''; }
    set('db-need', main < 40 ? this.t('deck.need', 'Add {n} more cards', { n: 40 - main })
      : main > 60 ? this.t('deck.tooMany', 'Remove {n} cards', { n: main - 60 }) : this.t('deck.ready', 'Your deck is ready'));
    this.markLibrary();
    document.querySelector('.stat.main')?.classList.toggle('valid', main >= 40 && main <= 60);
    document.querySelector('.stat.main')?.classList.toggle('invalid', main > 0 && (main < 40 || main > 60));
    document.querySelector('.stat.extra')?.classList.toggle('valid', extra <= 15);
    document.querySelector('.stat.side')?.classList.toggle('valid', side <= 15);
  }

  addCardToDeck(cardId, section = 'main', card = null, silent = false) {
    if (!this.currentDeck) {
      if (this.app.ui) this.app.ui.showToast('error', 'Deck', this.t('deck.saveFirst', 'Save deck first to validate'));
      return;
    }
    const t = (k, fb, prm) => this.t(k, fb, prm);
    const resolveCard = () => card || this.searchResults.find((c) => Number(c.id) === Number(cardId))
      || (this.currentDeck.main.concat(this.currentDeck.extra || [], this.currentDeck.side || [])
        .find((i) => Number(i.card_id) === Number(cardId)) || {}).card;

    let cd = resolveCard();
    if (this.isExtraDeckCard(cd) && section === 'main') section = 'extra';
    if (!this.isExtraDeckCard(cd) && section === 'extra') section = 'main';

    const limit = section === 'main' ? 60 : 15;
    const current = (this.currentDeck[section] || []).reduce((s, i) => s + i.count, 0);
    if (current >= limit) {
      if (this.app.ui && !silent) this.app.ui.showToast('error', 'Deck', t('deck.sectionFull', '{section} deck is full (max {max})', { section, max: limit }));
      return;
    }

    // hard 3-copy limit
    const used = this.usedCopies(cardId);
    if (used >= 3) {
      if (this.app.ui && !silent) this.app.ui.showToast('error', 'Deck', t('deck.maxThree', 'Maximum 3 copies allowed per card'));
      return;
    }
    // ownership is informational (badge / "owned only" filter): any pool card can be played

    const existing = (this.currentDeck[section] || []).find((i) => Number(i.card_id) === Number(cardId));
    if (existing) existing.count += 1;
    else {
      if (!cd) cd = { id: cardId, name: `Card ${cardId}` };
      (this.currentDeck[section] = this.currentDeck[section] || []).push({ card_id: Number(cardId), count: 1, card: cd });
    }
    this.renderDeckSection(section);
    this.updateDeckStats();
    this.renderAnalysis();
    this.setDirty(true);
  }

  removeCardFromDeck(cardId, section, card = null, silent = false) {
    if (!this.currentDeck) return;
    const list = this.currentDeck[section] || [];
    const idx = list.findIndex((i) => Number(i.card_id) === Number(cardId));
    if (idx === -1) return;
    const item = list[idx];
    item.count -= 1;
    const nm = card ? this.name(card) : (item.card ? this.name(item.card) : `Card ${cardId}`);
    if (item.count <= 0) list.splice(idx, 1);
    this.renderDeckSection(section);
    this.updateDeckStats();
    this.renderAnalysis();
    this.setDirty(true);
  }

  // ------------------------------------------------ analysis
  renderAnalysis() {
    const host = document.getElementById('deck-analysis');
    if (!host || !this.currentDeck) return;
    const main = (this.currentDeck.main || []).flatMap((i) => Array(i.count).fill(i.card || {}));
    const extra = (this.currentDeck.extra || []).reduce((s, i) => s + i.count, 0);
    const side = (this.currentDeck.side || []).reduce((s, i) => s + i.count, 0);
    const t = (k, fb) => this.t(k, fb);

    const monsters = main.filter((c) => String(c.type || '').includes('Monster'));
    const spells = main.filter((c) => String(c.type || '') === 'Spell Card');
    const traps = main.filter((c) => String(c.type || '') === 'Trap Card');
    const levels = monsters.map((c) => Number(c.level || 0)).filter((lv) => lv > 0);
    const atks = monsters.map((c) => Number(c.atk || c.baseAtk || 0)).filter((a) => a >= 0);
    const avg = (arr) => arr.length ? Math.round(arr.reduce((s, x) => s + x, 0) / arr.length) : 0;

    // level curve (1..8+)
    const curve = new Array(9).fill(0);
    for (const lv of levels) curve[Math.min(8, lv - 1)] += 1;
    const maxCurve = Math.max(1, ...curve);

    const topCounts = (key) => {
      const m = new Map();
      for (const c of monsters) {
        const vals = String(c[key] || '').split(/,\s*|\s*\/\s*/);
        for (const v of vals) { const k = v.trim(); if (k) m.set(k, (m.get(k) || 0) + 1); }
      }
      return [...m.entries()].sort((a, b) => b[1] - a[1]).slice(0, 3);
    };
    const races = topCounts('race');
    const attrs = topCounts('attribute');

    const bar = (v, max, cls) => `<div class="analysis-bar"><div class="analysis-bar-fill ${cls}" style="width:${Math.round((v / max) * 100)}%"></div><span>${v}</span></div>`;

    const curveBars = curve.map((v, i) => `
      <div class="curve-col" title="${i + 1}${i === 8 ? '+' : ''}">
        <div class="curve-bar" style="height:${Math.round((v / maxCurve) * 64)}px"></div>
        <span class="curve-n">${v || ''}</span>
        <span class="curve-lv">${i + 1}${i === 8 ? '+' : ''}</span>
      </div>`).join('');

    const chip = ([k, v]) => `<span class="analysis-chip">${this.escapeHtml(k)} <b>${v}</b></span>`;

    const total = main.length;
    const pct = (x) => total ? Math.round((x / total) * 100) : 0;

    // one-line summary under the tabs — glanceable without opening the details
    const quick = document.getElementById('deck-quick');
    if (quick) {
      quick.innerHTML = `
        <span class="quick-title"><i class="fa-solid fa-chart-simple" aria-hidden="true"></i> ${t('deck.analysis', 'Deck Analysis')}</span>
        <span class="quick-chip m">${t('deck.monsters', 'Monsters')} <b>${monsters.length}</b></span>
        <span class="quick-chip s">${t('deck.spells', 'Spells')} <b>${spells.length}</b></span>
        <span class="quick-chip t">${t('deck.traps', 'Traps')} <b>${traps.length}</b></span>
        <span class="quick-chip">${t('deck.avgLevel', 'Avg Level')} <b>${avg(levels)}</b></span>
        <span class="quick-chip">${t('deck.avgAtk', 'Avg ATK')} <b>${avg(atks)}</b></span>
        <i class="fa-solid fa-chevron-down quick-caret" aria-hidden="true"></i>`;
    }

    host.innerHTML = `
      <div class="analysis-head">
        <h3><i class="fa-solid fa-chart-simple" aria-hidden="true"></i> ${t('deck.analysis', 'Deck Analysis')}</h3>
        <span class="analysis-sub">${extra}/${t('deck.extraShort', 'EX')} · ${side}/${t('deck.sideShort', 'SD')}</span>
      </div>
      <div class="analysis-grid">
        <div class="analysis-block">
          <div class="analysis-row"><span class="analysis-label">${t('deck.monsters', 'Monsters')}</span>${bar(monsters.length, Math.max(1, total), 'm')}</div>
          <div class="analysis-row"><span class="analysis-label">${t('deck.spells', 'Spells')}</span>${bar(spells.length, Math.max(1, total), 's')}</div>
          <div class="analysis-row"><span class="analysis-label">${t('deck.traps', 'Traps')}</span>${bar(traps.length, Math.max(1, total), 't')}</div>
          <div class="analysis-chips">${attrs.map(chip).join('') || `<span class="analysis-chip dim">${t('deck.none', '—')}</span>`}</div>
        </div>
        <div class="analysis-block">
          <div class="analysis-nums">
            <div><b>${avg(levels)}</b><span>${t('deck.avgLevel', 'Avg Level')}</span></div>
            <div><b>${avg(atks)}</b><span>${t('deck.avgAtk', 'Avg ATK')}</span></div>
            <div><b>${atks.length ? Math.max(...atks) : 0}</b><span>${t('deck.maxAtk', 'Max ATK')}</span></div>
          </div>
          <div class="analysis-chips">${races.map(chip).join('') || `<span class="analysis-chip dim">${t('deck.none', '—')}</span>`}</div>
        </div>
      </div>
      <div class="analysis-curve">${curveBars}</div>
    `;
  }

  // ------------------------------------------------ persistence
  async saveDeck() {
    if (!this.currentDeck) return;
    const name = (document.getElementById('deck-name')?.value || this.currentDeck.name || '').trim().slice(0, 40);
    if (!name) {
      if (this.app.ui) this.app.ui.showToast('error', 'Deck', this.t('deck.enterName', 'Please enter a deck name'));
      return;
    }
    this.currentDeck.name = name;
    const map = (sec) => (this.currentDeck[sec] || []).map((i) => ({ card_id: i.card_id, count: i.count, deck_section: sec }));
    const payload = { mainDeck: map('main'), extraDeck: map('extra'), sideDeck: map('side') };
    try {
      if (this.currentDeckId) {
        await this.app.api.updateDeck(this.currentDeckId, payload);
      } else {
        const created = await this.app.api.createDeck(name, this.currentDeck.description || '');
        const newId = created?.deck?.id ?? created?.deck?.deck_id ?? created?.id;
        if (!newId) throw new Error(this.t('deck.saveFailed', 'Could not create the deck'));
        this.currentDeckId = newId;
        await this.app.api.updateDeck(newId, payload);
      }
      if (this.app.ui) this.app.ui.showToast('success', 'Deck', this.t('deck.saved', 'Deck saved successfully!'));
      this.setDirty(false);
      this.loadDecks();
    } catch (error) {
      if (this.app.ui) this.app.ui.showToast('error', 'Deck', error.message || 'Save failed');
    }
  }

  async validateDeck() {
    if (!this.currentDeckId) {
      // auto-save first so validation can run
      await this.saveDeck();
      if (!this.currentDeckId) return;
    }
    try {
      const res = await this.app.api.validateDeck(this.currentDeckId);
      const valid = res?.valid ?? res?.data?.valid;
      const errors = res?.errors ?? res?.data?.errors ?? [];
      if (valid) {
        if (this.app.ui) this.app.ui.showToast('success', 'Deck', this.t('deck.valid', 'Deck is valid!'));
      } else {
        const msg = (errors || []).join('\n');
        if (this.app.ui) this.app.ui.showToast('error', 'Deck', `${this.t('deck.invalid', 'Deck invalid:')}\n${msg}`, 10000);
      }
    } catch (error) {
      if (this.app.ui) this.app.ui.showToast('error', 'Deck', error.message || 'Validation failed');
    }
  }

  async deleteDeck(deckId) {
    const found = (this.decks || []).find((d) => String(d.id) === String(deckId));
    const deckName = found?.name || `Deck #${deckId}`;
    const doIt = () => this._confirmDelete(deckId);
    if (this.app.ui && this.app.ui.confirm) {
      this.app.ui.confirm(
        this.t('deck.deleteConfirmTitle', 'Delete Deck'),
        this.t('deck.deleteConfirmMsg', 'Delete "{name}"? This cannot be undone.', { name: deckName }),
        doIt,
      );
    } else doIt();
  }

  async _confirmDelete(deckId) {
    try {
      await this.app.api.deleteDeck(deckId);
      if (this.app.ui) this.app.ui.showToast('success', 'Deck', this.t('deck.deleted', 'Deck deleted'));
      if (String(this.currentDeckId) === String(deckId)) {
        this.currentDeck = null;
        this.currentDeckId = null;
        this.closeEditor();
      }
      this.loadDecks();
    } catch (error) {
      if (this.app.ui) this.app.ui.showToast('error', 'Deck', error.message || 'Delete failed');
    }
  }

  openCreateDeckModal() {
    document.getElementById('create-deck-modal').style.display = 'flex';
    setTimeout(() => document.getElementById('new-deck-name')?.focus(), 50);
  }

  closeCreateDeckModal() {
    document.getElementById('create-deck-modal').style.display = 'none';
  }

  async createDeck() {
    const nameInput = document.getElementById('new-deck-name');
    const descInput = document.getElementById('new-deck-desc');
    const name = (nameInput?.value || '').trim().slice(0, 40);
    if (!name) {
      if (this.app.ui) this.app.ui.showToast('error', 'Deck', this.t('deck.enterName', 'Please enter a deck name'));
      return;
    }
    try {
      const res = await this.app.api.createDeck(name, (descInput?.value || '').trim());
      const newId = res?.deck?.id ?? res?.deck?.deck_id ?? res?.id;
      this.closeCreateDeckModal();
      if (this.app.ui) this.app.ui.showToast('success', 'Deck', this.t('deck.created', 'Deck created!'));
      if (newId) await this.loadDeck(newId); else this.loadDecks();
    } catch (error) {
      if (this.app.ui) this.app.ui.showToast('error', 'Deck', error.message || 'Create failed');
    }
  }

  escapeHtml(text) {
    const div = document.createElement('div');
    div.textContent = text == null ? '' : String(text);
    return div.innerHTML;
  }
}

window.DeckBuilder = DeckBuilder;

// ============================================
   // Cards - Card Rendering & Search
   // ============================================

console.log('cards.js module executing...');

class CardRenderer {
  constructor(app) {
    this.app = app;
    this.searchDebounce = null;
    this.currentSearch = null;
  }
  
  // Render a card element
  renderCard(card, options = {}) {
    const {
      size = 'normal', // 'small', 'normal', 'large'
      selectable = false,
      selected = false,
      draggable = false,
      showCount = false,
      count = 1,
      faceDown = false,
      inDefense = false,
      clickable = true,
      className = '',
    } = options;
    
    // Bigger cards everywhere (user request: cards were too small, esp. on phones).
    // small = deck rows / search results, normal = grids & hand, large = hero previews.
    const widths = { small: 150, normal: 215, large: 300 };
    const heights = { small: 214, normal: 307, large: 428 };
    const width = widths[size];
    const height = heights[size];
    
    const imageUrl = faceDown ? '/assets/cards/back.png?v=2' : this.app.getCardImageUrl(card, size === 'small' ? 'small' : 'normal');
    const typeColor = this.app.getTypeColor(card.type);
    const rarityColor = this.app.getRarityColor(card.rarity || 1);
    
    const cardEl = document.createElement('div');
    cardEl.className = `card-item ${className} ${selected ? 'selected' : ''} ${faceDown ? 'face-down' : ''}`;
    cardEl.style.width = `${width}px`;
    cardEl.style.height = `${height}px`;
    cardEl.dataset.cardId = card.id;
    cardEl.dataset.instanceId = card.instanceId || '';
    // every clickable card is a real button-like target with a visible name —
    // cards are useless if you cannot tell what they are
    cardEl.setAttribute('role', 'button');
    cardEl.setAttribute('tabindex', '0');
    cardEl.setAttribute('aria-label', this.app.i18n?.cardName(card) || card.name || 'card');
    
    if (selectable) cardEl.classList.add('selectable');
    if (draggable) cardEl.setAttribute('draggable', 'true');
    
    // Card border based on type
    cardEl.style.borderColor = typeColor;
    
    if (inDefense) {
      cardEl.style.transform = 'rotate(90deg)';
      cardEl.style.width = `${height}px`;
      cardEl.style.height = `${width}px`;
    }
    
    // Face-up cards use the classic-template SVG (title bar, stars, art, type line, text box,
    // ATK/DEF footer) so every screen shows the same card design as the duel board.
    const face = faceDown || !window.CardFace
      ? `<img class="card-image" src="${imageUrl}" alt="${this.escapeHtml(this.app.i18n?.cardName(card) || card.name)}" loading="lazy" decoding="async" onerror="this.src='/assets/cards/back.png?v=2'">`
      : new window.CardFace(card, this.app.i18n).html(false);
    cardEl.innerHTML = `
      ${face}
      ${showCount && count > 1 ? `<div class="card-count">${count}</div>` : ''}
      ${card.rarity ? `<div class="card-rarity" style="background: ${rarityColor}"></div>` : ''}
    `;

    // Tooltip events (pointer devices with a fine cursor only)
    if (clickable && !faceDown) {
      let tooltipTimeout;
      cardEl.addEventListener('mouseenter', (e) => {
        if (window.matchMedia('(hover: none)').matches) return; // touch uses the details modal
        tooltipTimeout = setTimeout(() => {
          this.app.ui.showCardTooltip(card, e.clientX, e.clientY);
        }, 350);
      });
      cardEl.addEventListener('mouseleave', () => {
        clearTimeout(tooltipTimeout);
        this.app.ui.hideCardTooltip();
      });
    }

    // Click / keyboard -> card details modal (the answer to "how do I see card info?")
    if (clickable) {
      cardEl.addEventListener('click', (e) => {
        if (selectable) {
          this.app.state.toggleCardSelection(card.instanceId || card.id);
          cardEl.classList.toggle('selected', this.app.state.getSelectedCards().includes(card.instanceId || card.id));
        }
        // always show the full details view; pages listening on card:click can still react
        if (!faceDown) this.app.ui.showCardDetails(card);
        this.app.emit('card:click', { card, element: cardEl, event: e });
      });
      cardEl.addEventListener('keydown', (e) => {
        if (e.key === 'Enter' || e.key === ' ') {
          e.preventDefault();
          if (!faceDown) this.app.ui.showCardDetails(card);
          this.app.emit('card:click', { card, element: cardEl, event: e });
        }
      });
    }
    
    // Drag events
    if (draggable) {
      cardEl.addEventListener('dragstart', (e) => this.handleDragStart(e, card));
      cardEl.addEventListener('dragend', () => this.handleDragEnd());
    }
    
    return cardEl;
  }
  
  // Render multiple cards in a grid
  renderCardGrid(cards, container, options = {}) {
    container.innerHTML = '';
    
    const fragment = document.createDocumentFragment();
    for (const card of cards) {
      fragment.appendChild(this.renderCard(card, options));
    }
    container.appendChild(fragment);
  }
  
  // Render hand cards (horizontal scroll)
  renderHand(cards, container, options = {}) {
    container.innerHTML = '';
    
    const fragment = document.createDocumentFragment();
    for (const card of cards) {
      fragment.appendChild(this.renderCard(card, {
        ...options,
        size: 'normal',
        clickable: true,
        draggable: true,
      }));
    }
    container.appendChild(fragment);
  }
  
  // Render field card (monster/spell/trap zone)
  renderFieldCard(card, container, options = {}) {
    container.innerHTML = '';
    
    if (!card) {
      // Empty zone placeholder
      const zoneEl = document.createElement('div');
      zoneEl.className = 'zone-empty';
      container.appendChild(zoneEl);
      return;
    }
    
    const cardEl = this.renderCard(card, {
      ...options,
      size: 'normal',
      clickable: true,
      faceDown: !card.faceUp,
      inDefense: card.inDefense,
    });
    
    container.appendChild(cardEl);
  }
  
  // Drag and drop handlers
  handleDragStart(event, card) {
    event.dataTransfer.effectAllowed = 'move';
    event.dataTransfer.setData('application/json', JSON.stringify({
      cardId: card.id,
      instanceId: card.instanceId,
      source: event.target.closest('[data-zone]')?.dataset.zone || 'hand',
    }));
    
    event.target.classList.add('dragging');
    this.app.state.setDraggedCard(card);
    
    // Add visual feedback
    setTimeout(() => {
      event.target.style.opacity = '0.5';
    }, 0);
  }
  
  handleDragEnd() {
    const dragging = document.querySelector('.dragging');
    if (dragging) {
      dragging.classList.remove('dragging');
      dragging.style.opacity = '';
    }
    this.app.state.clearDraggedCard();
  }
  
  // Handle drop zone
  makeDropZone(element, zoneType, callback) {
    element.addEventListener('dragover', (e) => {
      e.preventDefault();
      e.dataTransfer.dropEffect = 'move';
      element.classList.add('drag-over');
    });
    
    element.addEventListener('dragleave', () => {
      element.classList.remove('drag-over');
    });
    
    element.addEventListener('drop', (e) => {
      e.preventDefault();
      element.classList.remove('drag-over');
      
      try {
        const data = JSON.parse(e.dataTransfer.getData('application/json'));
        callback(data, zoneType);
      } catch (err) {
        console.error('Drop error:', err);
      }
    });
  }
  
  // Search handling
  handleSearch(query, filters = {}) {
    clearTimeout(this.searchDebounce);
    
    this.searchDebounce = setTimeout(async () => {
      try {
        const params = { q: query, ...filters, limit: 50 };
        const result = await this.app.api.searchCards(params);
        
        if (result.success) {
          this.app.emit('cards:search-results', { cards: result.cards, total: result.total });
        }
      } catch (error) {
        console.error('Search error:', error);
      }
    }, 300);
  }
  
  // Get card by ID (with caching)
  async getCard(cardId) {
    // Check cache first
    const cached = this.app.state.getCard(cardId);
    if (cached) return cached;
    
    try {
      const result = await this.app.api.getCard(cardId);
      if (result.success && result.card) {
        this.app.state.cardsCache.set(cardId, result.card);
        return result.card;
      }
    } catch (error) {
      console.error('Get card error:', error);
    }
    return null;
  }
  
  // WebSocket message handlers
  handleSearchResponse(message) {
    this.app.emit('cards:search-results', { cards: message.cards, total: message.total });
  }
  
  handleGetCardResponse(message) {
    if (message.card) {
      this.app.state.cardsCache.set(message.card.id, message.card);
      this.app.emit('cards:get-response', message.card);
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
window.CardRenderer = CardRenderer;
// ============================================
   // History - Duel History & Replays
   // ============================================

console.log('history.js module executing...');

class History {
  constructor(app) {
    this.app = app;
    this.duels = [];
    this.currentPage = 1;
    this.currentFilter = 'all';
    this.totalDuels = 0;
    this.currentReplay = null;
    this.replayIndex = 0;
    this.isReplayPlaying = false;
    this.replaySpeed = 1;
    this.replayInterval = null;
  }
  
  async show() {
    const t = (k, prm) => this.app.i18n.t(k, prm);
    const mainContent = document.getElementById('main-content');
    mainContent.innerHTML = this.getHistoryHTML();
    
    this.setupEventListeners();
    await this.loadHistory();
  }
  
  getHistoryHTML() {
    return `
      <div class="history-page">
        <div class="page-header">
          <h1 class="page-title">${t("history.title")}</h1>
          <p class="page-subtitle">${t("history.subtitle")}</p>
        </div>
        
        <div class="history-toolbar">
          <div class="filter-group">
            <select id="history-filter" class="form-select">
              <option value="all">${t("history.all")}</option>
              <option value="won">${t("common.won")}</option>
              <option value="lost">${t("common.lost")}</option>
              <option value="draw">${t("common.draws")}</option>
            </select>
          </div>
          
          <div class="search-group">
            <input type="text" id="history-search" class="form-input" placeholder="${t("history.searchOpponentPh")}">
          </div>
        </div>
        
        <div class="history-list" id="history-list">
          <!-- Duels will be rendered here -->
        </div>
        
        <div class="pagination" id="history-pagination">
          <button class="btn btn-secondary btn-sm" id="prev-page" disabled>${t("common.previous")}</button>
          <span class="pagination-info" id="pagination-info">Page 1</span>
          <button class="btn btn-secondary btn-sm" id="next-page" disabled>${t("common.next")}</button>
        </div>
        
        <!-- Replay Modal -->
        <div class="modal-overlay" id="replay-modal" style="display: none;">
          <div class="modal modal-xl">
            <div class="modal-header">
              <h2 class="modal-title">Duel Replay</h2>
              <button class="modal-close" aria-label="Close"><i class="fa-solid fa-xmark" aria-hidden="true"></i></button>
            </div>
            <div class="modal-body">
              <div class="replay-header-info" id="replay-header-info"></div>
              <div class="replay-controls">
                <button class="btn btn-secondary" id="replay-first" aria-label="First move"><i class="fa-solid fa-backward-step" aria-hidden="true"></i></button>
                <button class="btn btn-secondary" id="replay-prev" aria-label="Previous move"><i class="fa-solid fa-backward" aria-hidden="true"></i></button>
                <button class="btn btn-primary btn-lg" id="replay-play"><i class="fa-solid fa-play" aria-hidden="true"></i> Play</button>
                <button class="btn btn-secondary" id="replay-pause"><i class="fa-solid fa-pause" aria-hidden="true"></i> Pause</button>
                <button class="btn btn-secondary" id="replay-next" aria-label="Next move"><i class="fa-solid fa-forward" aria-hidden="true"></i></button>
                <button class="btn btn-secondary" id="replay-last" aria-label="Last move"><i class="fa-solid fa-forward-step" aria-hidden="true"></i></button>
                <div class="replay-slider-container">
                  <input type="range" id="replay-slider" min="0" max="100" value="0">
                </div>
                <span id="replay-turn-info">Turn 0 / 0</span>
                <span id="replay-speed">1x</span>
                <button class="btn btn-ghost btn-sm" id="replay-speed-btn">1x</button>
              </div>
              <div class="replay-field" id="replay-field">
                <!-- Field will be rendered here -->
              </div>
              <div class="replay-log" id="replay-log"></div>
            </div>
            <div class="modal-footer">
              <button class="btn btn-secondary" id="close-replay">${t("common.close")}</button>
            </div>
          </div>
        </div>
      </div>
    `;
  }
  
  setupEventListeners() {
    // Filter
    document.getElementById('history-filter')?.addEventListener('change', (e) => {
      this.currentFilter = e.target.value;
      this.currentPage = 1;
      this.loadHistory();
    });
    
    // Search
    document.getElementById('history-search')?.addEventListener('input', this.app.debounce((e) => {
      this.searchHistory(e.target.value);
    }, 300));
    
    // Pagination
    document.getElementById('prev-page')?.addEventListener('click', () => this.changePage(-1));
    document.getElementById('next-page')?.addEventListener('click', () => this.changePage(1));
    
    // Replay modal
    document.getElementById('close-replay')?.addEventListener('click', () => this.closeReplay());
    document.getElementById('replay-modal')?.querySelector('.modal-close')?.addEventListener('click', () => this.closeReplay());
    
    // Replay controls
    document.getElementById('replay-play')?.addEventListener('click', () => this.playReplay());
    document.getElementById('replay-pause')?.addEventListener('click', () => this.pauseReplay());
    document.getElementById('replay-first')?.addEventListener('click', () => this.seekReplay(0));
    document.getElementById('replay-prev')?.addEventListener('click', () => this.replayStep(-1));
    document.getElementById('replay-next')?.addEventListener('click', () => this.replayStep(1));
    document.getElementById('replay-last')?.addEventListener('click', () => this.seekReplay(100));
    document.getElementById('replay-slider')?.addEventListener('input', (e) => this.seekReplay(e.target.value));
    document.getElementById('replay-speed-btn')?.addEventListener('click', () => this.toggleReplaySpeed());
  }
  
  async loadHistory() {
    try {
      const result = await this.app.api.getHistory({
        filter: this.currentFilter,
        limit: 20,
        offset: (this.currentPage - 1) * 20,
      });
      
      if (result.success) {
        this.duels = result.duels;
        this.totalDuels = result.total;
        this.renderHistory();
        this.updatePagination();
      }
    } catch (error) {
      console.error('Load history error:', error);
      this.app.ui.showToast('error', this.app.i18n.t('toast.pageFailed'));
    }
  }
  
  async searchHistory(query) {
    // Could implement search
  }
  
  renderHistory() {
    const container = document.getElementById('history-list');
    
    if (!this.duels.length) {
      container.innerHTML = `
        <div class="empty-state" style="grid-column: 1 / -1;">
          <i class="fa-solid fa-clock-rotate-left empty-state-icon" aria-hidden="true"></i>
          <h3 class="empty-state-title">${t("history.noDuels")}</h3>
          <p class="empty-state-message">${this.currentFilter !== 'all' ? `No ${this.currentFilter} duels yet` : 'Start dueling to build your history!'}</p>
        </div>
      `;
      return;
    }
    
    container.innerHTML = this.duels.map(duel => `
      <div class="history-card" data-duel-id="${duel.duel_id}">
        <div class="history-result ${duel.won ? 'win' : duel.won === false ? 'loss' : 'draw'}">
          ${duel.won ? '<i class="fa-solid fa-trophy" aria-hidden="true"></i> VICTORY' : duel.won === false ? '<i class="fa-solid fa-xmark" aria-hidden="true"></i> DEFEAT' : '<i class="fa-solid fa-handshake" aria-hidden="true"></i> DRAW'}
        </div>
        
        <div class="history-opponent">
          <img src="${duel.opponent_avatar || '/assets/avatars/default.png?v=2'}" alt="" class="history-avatar">
          <div class="history-opponent-info">
            <span class="history-opponent-name">${this.escapeHtml(duel.opponent_name)}</span>
            <span class="history-date">${this.app.ui.formatDate(duel.started_at)}</span>
          </div>
        </div>
        
        <div class="history-details">
          <div class="history-lp">
            <span class="your-lp">You: ${duel.your_lp.toLocaleString()}</span>
            <span class="vs">VS</span>
            <span class="opp-lp">${duel.opponent_name}: ${duel.opponent_lp.toLocaleString()}</span>
          </div>
          <div class="history-meta">
            <span>${duel.turns} turns</span>
            <span>${duel.ranked ? 'Ranked' : 'Casual'}</span>
            <span>+${duel.coins_earned} coins</span>
          </div>
        </div>
        
        <div class="history-actions">
          <button class="btn btn-secondary btn-sm view-replay-btn" data-duel-id="${duel.duel_id}">
            <i class="fa-solid fa-play" aria-hidden="true"></i>
            Replay
          </button>
        </div>
      </div>
    `).join('');
    
    // Replay buttons
    container.querySelectorAll('.view-replay-btn').forEach(btn => {
      btn.addEventListener('click', () => this.openReplay(btn.dataset.duelId));
    });
  }
  
  updatePagination() {
    const totalPages = Math.ceil(this.totalDuels / 20);
    const info = document.getElementById('pagination-info');
    const prevBtn = document.getElementById('prev-page');
    const nextBtn = document.getElementById('next-page');
    
    if (info) info.textContent = `Page ${this.currentPage} of ${totalPages || 1}`;
    if (prevBtn) prevBtn.disabled = this.currentPage <= 1;
    if (nextBtn) nextBtn.disabled = this.currentPage >= totalPages;
  }
  
  changePage(delta) {
    const totalPages = Math.ceil(this.totalDuels / 20);
    const newPage = this.currentPage + delta;
    
    if (newPage >= 1 && newPage <= totalPages) {
      this.currentPage = newPage;
      this.loadHistory();
    }
  }
  
  async openReplay(duelId) {
    try {
      const result = await this.app.api.getReplay(duelId);
      if (result.success) {
        this.currentReplay = result.replay;
        this.replayIndex = 0;
        this.isReplayPlaying = false;
        this.replaySpeed = 1;
        
        this.renderReplayHeader();
        this.renderReplayField();
        this.renderReplayLog();
        
        document.getElementById('replay-modal').style.display = 'flex';
      }
    } catch (error) {
      this.app.ui.showToast('error', this.app.i18n.t('toast.pageFailed'));
    }
  }
  
  closeReplay() {
    document.getElementById('replay-modal').style.display = 'none';
    this.isReplayPlaying = false;
    clearInterval(this.replayInterval);
  }
  
  renderReplayHeader() {
    const replay = this.currentReplay;
    const container = document.getElementById('replay-header-info');
    
    container.innerHTML = `
      <div class="replay-header">
        <div class="replay-players">
          <div class="replay-player ${replay.player.userId === replay.winner ? 'winner' : ''}">
            <img src="${replay.player.avatar_url || '/assets/avatars/default.png?v=2'}" alt="" class="replay-avatar">
            <div>
              <span class="replay-player-name">${this.escapeHtml(replay.player.username)}</span>
              <span class="replay-lp">${replay.player.lp} LP</span>
            </div>
          </div>
          <span class="replay-vs">VS</span>
          <div class="replay-player ${replay.opponent.userId === replay.winner ? 'winner' : ''}">
            <div>
              <span class="replay-player-name">${this.escapeHtml(replay.opponent.username)}</span>
              <span class="replay-lp">${replay.opponent.lp} LP</span>
            </div>
            <img src="${replay.opponent.avatar_url || '/assets/avatars/default.png?v=2'}" alt="" class="replay-avatar">
          </div>
        </div>
        <div class="replay-meta">
          <span>Turn ${this.replayIndex + 1} / ${replay.actions.length}</span>
          <span>${replay.ranked ? 'Ranked' : 'Casual'}</span>
        </div>
      </div>
    `;
  }
  
  renderReplayField() {
    // Render the field state at current replay index
    // This would use the same field rendering as duel.js
  }
  
  renderReplayLog() {
    const replay = this.currentReplay;
    const container = document.getElementById('replay-log');
    
    // Show actions up to current index
    const visibleActions = replay.actions.slice(0, this.replayIndex + 1);
    
    container.innerHTML = visibleActions.map((action, index) => `
      <div class="replay-log-entry ${index === this.replayIndex ? 'current' : ''}">
        <span class="log-turn">T${action.turn}</span>
        <span class="log-phase">${this.getPhaseName(action.phase)}</span>
        <span class="log-player">${this.escapeHtml(action.player_name)}</span>
        <span class="log-action">${this.escapeHtml(action.action)}: ${this.escapeHtml(action.details)}</span>
      </div>
    `).join('');
    
    // Scroll to current
    const currentEntry = container.querySelector('.replay-log-entry.current');
    if (currentEntry) {
      currentEntry.scrollIntoView({ behavior: 'smooth', block: 'center' });
    }
  }
  
  getPhaseName(phase) {
    const names = ['Draw', 'Standby', 'Main 1', 'Battle', 'Main 2', 'End'];
    return names[phase] || 'Unknown';
  }
  
  // Replay controls
  playReplay() {
    if (this.isReplayPlaying) return;
    
    this.isReplayPlaying = true;
    document.getElementById('replay-play').style.display = 'none';
    document.getElementById('replay-pause').style.display = 'inline-flex';
    
    this.replayInterval = setInterval(() => {
      this.replayStep(1);
    }, 2000 / this.replaySpeed);
  }
  
  pauseReplay() {
    this.isReplayPlaying = false;
    clearInterval(this.replayInterval);
    document.getElementById('replay-play').style.display = 'inline-flex';
    document.getElementById('replay-pause').style.display = 'none';
  }
  
  replayStep(delta) {
    const replay = this.currentReplay;
    const newIndex = Math.max(0, Math.min(replay.actions.length - 1, this.replayIndex + delta));
    
    if (newIndex !== this.replayIndex) {
      this.replayIndex = newIndex;
      this.updateReplayUI();
    }
  }
  
  seekReplay(percent) {
    const replay = this.currentReplay;
    const index = Math.round((replay.actions.length - 1) * (percent / 100));
    this.replayIndex = Math.max(0, Math.min(replay.actions.length - 1, index));
    this.updateReplayUI();
  }
  
  updateReplayUI() {
    document.getElementById('replay-slider').value = (this.replayIndex / (this.currentReplay.actions.length - 1)) * 100;
    document.getElementById('replay-turn-info').textContent = `Turn ${this.replayIndex + 1} / ${this.currentReplay.actions.length}`;
    this.renderReplayHeader();
    this.renderReplayField();
    this.renderReplayLog();
  }
  
  toggleReplaySpeed() {
    const speeds = [0.5, 1, 2, 4];
    const currentIndex = speeds.indexOf(this.replaySpeed);
    this.replaySpeed = speeds[(currentIndex + 1) % speeds.length];
    document.getElementById('replay-speed').textContent = `${this.replaySpeed}x`;
    document.getElementById('replay-speed-btn').textContent = `${this.replaySpeed}x`;
    
    if (this.isReplayPlaying) {
      this.pauseReplay();
      this.playReplay();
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
window.History = History;
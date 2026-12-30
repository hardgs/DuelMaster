// ============================================
   // Profile - Duelist Card, Stats, Titles, Decks, Activity
   // ============================================

class Profile {
  constructor(app) {
    this.app = app;
    this.profileUser = null;
    this.isSelf = false;
    this.selectedAvatar = null;
    this._history = [];
  }

  t(key, params) { return this.app.i18n.t(key, params); }

  async show(userId = null) {
    this.isSelf = !userId || String(userId) === String(this.app.state.user?.id);
    this.profileUser = null;
    this._history = [];

    const mainContent = document.getElementById('main-content');
    mainContent.innerHTML = this.getProfileHTML();
    this.setupEventListeners();

    if (this.isSelf) await this.loadMyProfile(userId);
    else await this.loadProfile(userId);
  }

  async loadMyProfile() {
    try {
      const [profile, titles] = await Promise.all([
        this.app.api.getProfile(),
        this.app.api.getTitles().catch(() => null),
      ]);
      if (profile?.success) {
        this.profileUser = profile.user;
        if (titles?.success) this.app.state.setTitlesCache(titles.all_titles || []);
        this.renderProfile();
        this.loadAccountSettings(profile.user);
        this.loadRecentDuels();
      }
    } catch (error) {
      console.error('Load profile error:', error);
      this.app.ui.showToast('error', error.message || this.t('toast.pageFailed'));
    }
  }

  async loadProfile(userId) {
    try {
      const result = await this.app.api.getProfile(userId);
      if (result.success) {
        this.profileUser = result.user;
        this.isSelf = !!result.is_self;
        this.renderProfile();
        this.loadRecentDuels();
      }
    } catch (error) {
      console.error('Load profile error:', error);
      this.app.ui.showToast('error', error.message || this.t('toast.pageFailed'));
    }
  }

  getProfileHTML() {
    const t = (k, p) => this.t(k, p);
    return `
      <div class="profile-page page">
        <header class="profile-hero">
          <div class="profile-hero-glow" aria-hidden="true"></div>
          <div class="profile-identity">
            <div class="profile-avatar-wrap">
              <img id="profile-avatar" src="/assets/avatars/default.png?v=2" alt="" class="profile-avatar">
              ${this.isSelf ? `
                <button class="profile-avatar-edit" id="avatar-edit-btn" aria-label="${t('profile.editAvatar')}" title="${t('profile.editAvatar')}">
                  <i class="fa-solid fa-pen" aria-hidden="true"></i>
                </button>` : ''}
            </div>
            <div class="profile-names">
              <div class="profile-name-row">
                <h1 class="profile-username" id="profile-username"><span class="skeleton-line w-40"></span></h1>
                <span class="profile-title" id="profile-title"></span>
              </div>
              <div class="profile-meta" id="profile-meta">
                <span class="meta-chip" id="profile-id"><i class="fa-solid fa-hashtag" aria-hidden="true"></i><span>—</span></span>
                <span class="meta-chip"><i class="fa-solid fa-calendar-days" aria-hidden="true"></i><span id="profile-join-date">—</span></span>
                <span class="meta-chip gold"><i class="fa-solid fa-coins" aria-hidden="true"></i><span id="profile-coins">0</span></span>
                <span class="meta-chip" id="profile-level" hidden></span>
              </div>
            </div>
          </div>
          <div class="profile-hero-badge" id="profile-hero-rate" aria-hidden="true">
            <span class="profile-hero-rate-value">—</span>
            <span class="profile-hero-rate-label">${t('profile.winRate')}</span>
          </div>
        </header>

        <div class="profile-tabs" role="tablist" aria-label="${t('profile.title')}">
          <button class="tab-btn active" role="tab" aria-selected="true" data-tab="stats"><i class="fa-solid fa-chart-simple" aria-hidden="true"></i>${t('profile.tabStats')}</button>
          <button class="tab-btn" role="tab" aria-selected="false" data-tab="titles"><i class="fa-solid fa-medal" aria-hidden="true"></i>${t('profile.tabTitles')}</button>
          <button class="tab-btn" role="tab" aria-selected="false" data-tab="decks"><i class="fa-solid fa-layer-group" aria-hidden="true"></i>${t('profile.tabDecks')}</button>
          <button class="tab-btn" role="tab" aria-selected="false" data-tab="activity"><i class="fa-solid fa-clock-rotate-left" aria-hidden="true"></i>${t('profile.tabActivity')}</button>
        </div>

        <div class="profile-content">
          <!-- Overview -->
          <div class="tab-panel active" id="stats-panel" role="tabpanel">
            <div class="stats-grid">
              <div class="stat-card stat-win"><div class="stat-icon"><i class="fa-solid fa-trophy" aria-hidden="true"></i></div><div><div class="stat-value" id="stat-wins">0</div><div class="stat-label">${t('common.won')}</div></div></div>
              <div class="stat-card stat-loss"><div class="stat-icon"><i class="fa-solid fa-heart-crack" aria-hidden="true"></i></div><div><div class="stat-value" id="stat-losses">0</div><div class="stat-label">${t('common.lost')}</div></div></div>
              <div class="stat-card stat-draw"><div class="stat-icon"><i class="fa-solid fa-equals" aria-hidden="true"></i></div><div><div class="stat-value" id="stat-draws">0</div><div class="stat-label">${t('common.draws')}</div></div></div>
              <div class="stat-card stat-total"><div class="stat-icon"><i class="fa-solid fa-gamepad" aria-hidden="true"></i></div><div><div class="stat-value" id="stat-total">0</div><div class="stat-label">${t('profile.totalDuels')}</div></div></div>
              <div class="stat-card stat-rate"><div class="stat-icon"><i class="fa-solid fa-percent" aria-hidden="true"></i></div><div><div class="stat-value" id="stat-winrate">0%</div><div class="stat-label">${t('profile.winRate')}</div></div></div>
              <div class="stat-card stat-xp"><div class="stat-icon"><i class="fa-solid fa-bolt" aria-hidden="true"></i></div><div><div class="stat-value" id="stat-streak">0</div><div class="stat-label">${t('profile.xp')}</div></div></div>
            </div>

            <div class="profile-overview-row">
              <section class="profile-panel">
                <div class="section-header"><h3><i class="fa-solid fa-wave-square" aria-hidden="true"></i>${t('profile.recentDuels')}</h3></div>
                <div class="profile-history-strip" id="profile-history-strip" aria-label="${t('profile.recentDuels')}"></div>
                <div class="profile-recent-list" id="profile-recent-list"></div>
              </section>
            </div>
          </div>

          <!-- Titles -->
          <div class="tab-panel" id="titles-panel" role="tabpanel">
            <section class="profile-panel">
              <div class="section-header"><h3>${t('profile.equippedTitle')}</h3></div>
              <div class="equipped-title-display" id="equipped-title-display"></div>
            </section>
            <section class="profile-panel">
              <div class="section-header"><h3>${t('profile.ownedTitles')}</h3></div>
              <div class="titles-grid" id="owned-titles-grid"></div>
            </section>
            <section class="profile-panel">
              <div class="section-header"><h3>${t('profile.availableTitles')}</h3></div>
              <div class="titles-grid titles-grid-locked" id="available-titles-grid"></div>
            </section>
          </div>

          <!-- Decks -->
          <div class="tab-panel" id="decks-panel" role="tabpanel">
            <div class="decks-summary" id="decks-summary"></div>
          </div>

          <!-- Activity -->
          <div class="tab-panel" id="activity-panel" role="tabpanel">
            <section class="profile-panel">
              <div class="section-header">
                <h3><i class="fa-solid fa-clock-rotate-left" aria-hidden="true"></i>${t('profile.recentDuels')}</h3>
                <a href="#history" class="btn btn-ghost btn-sm" data-route="history">${t('menu.history')} <i class="fa-solid fa-arrow-right" aria-hidden="true"></i></a>
              </div>
              <div class="profile-recent-list" id="profile-activity-list"></div>
            </section>
          </div>
        </div>

        <div id="account-settings-slot"></div>

        <!-- Avatar modal (self only) -->
        ${this.isSelf ? `
        <div class="modal-overlay profile-modal" id="avatar-modal" style="display: none;" role="dialog" aria-modal="true" aria-label="${t('profile.changeAvatar')}">
          <div class="modal">
            <div class="modal-header">
              <h2 class="modal-title">${t('profile.changeAvatar')}</h2>
              <button class="modal-close" data-avatar-close aria-label="${t('common.close')}"><i class="fa-solid fa-xmark" aria-hidden="true"></i></button>
            </div>
            <div class="modal-body">
              <div class="avatar-options" id="avatar-options" role="radiogroup" aria-label="${t('profile.changeAvatar')}"></div>
              <p class="form-help avatar-hint">${t('profile.avatarHint')}</p>
            </div>
            <div class="modal-footer">
              <button class="btn btn-secondary" data-avatar-close>${t('common.cancel')}</button>
              <button class="btn btn-primary" id="save-avatar">${t('common.save')}</button>
            </div>
          </div>
        </div>` : ''}
      </div>
    `;
  }

  setupEventListeners() {
    document.querySelectorAll('.profile-tabs .tab-btn[data-tab]').forEach((btn) => {
      btn.addEventListener('click', () => this.switchTab(btn.dataset.tab));
    });
    document.getElementById('avatar-edit-btn')?.addEventListener('click', () => this.openAvatarModal());
    document.getElementById('save-avatar')?.addEventListener('click', () => this.saveAvatar());
    document.querySelectorAll('[data-avatar-close]').forEach((el) => el.addEventListener('click', () => this.closeAvatarModal()));
  }

  async loadRecentDuels() {
    const list = document.getElementById('profile-recent-list');
    const strip = document.getElementById('profile-history-strip');
    const activity = document.getElementById('profile-activity-list');
    if (!list && !activity) return;
    try {
      const res = await this.app.api.getHistory({ limit: 10, offset: 0, filter: 'all' });
      this._history = res.duels || [];
    } catch (e) { this._history = []; }
    this.renderHistory();
  }

  renderHistory() {
    const duels = this._history;
    const t = (k) => this.t(k);
    const real = duels.filter((d) => d.ended_at);
    const meId = this.app.state.user?.id;
    const resultOf = (d) => {
      if (d.winner_id == null && !d.winner_is_ai) return 'draw';
      return d.winner_id === meId ? 'win' : 'loss';
    };
    const opponentOf = (d) => {
      if (d.is_ai || d.is_ai_duel) return String(d.player1_id === meId ? (d.player2_name || 'AI') : 'AI');
      if (d.player1_id === meId) return d.player2_name || '—';
      return d.player1_name || '—';
    };
    const recent = real.slice(0, 12);
    const counts = recent.reduce((a, d) => { a[resultOf(d)]++; return a; }, { win: 0, loss: 0, draw: 0 });
    const total = counts.win + counts.loss + counts.draw;
    const pct = total ? Math.round((counts.win / total) * 100) : 0;

    // bar strip on overview
    const strip = document.getElementById('profile-history-strip');
    if (strip) {
      if (!total) {
        strip.innerHTML = `<div class="empty-inline">${t('profile.noDuelsHint')}</div>`;
      } else {
        strip.innerHTML = `
          <div class="strip-bars" aria-hidden="true">${recent.map((d) => `<span class="strip-bar ${resultOf(d)}"></span>`).join('')}</div>
          <div class="strip-legend">
            <span class="win"><b>${counts.win}</b> ${t('profile.winShort')}</span>
            <span class="loss"><b>${counts.loss}</b> ${t('profile.lossShort')}</span>
            <span class="draw"><b>${counts.draw}</b> ${t('profile.drawShort')}</span>
            <span class="rate">${pct}%</span>
          </div>`;
      }
    }

    const rows = (duels.length ? duels : []).map((d) => {
      const r = resultOf(d);
      const label = r === 'win' ? t('common.won') : r === 'loss' ? t('common.lost') : t('common.draws');
      const opp = opponentOf(d);
      const when = d.ended_at || d.started_at || d.created_at;
      return `<a class="recent-duel ${r}" href="#history">
        <span class="recent-duel-badge">${label}</span>
        <span class="recent-duel-vs">vs <b>${this.escapeHtml(String(opp))}</b></span>
        <span class="recent-duel-meta">${when ? this.escapeHtml(this.app.ui.formatDate(when)) : ''}</span>
        <i class="fa-solid fa-chevron-right" aria-hidden="true"></i>
      </a>`;
    }).join('');

    const empty = `<div class="empty-state compact">
        <i class="fa-solid fa-gamepad empty-state-icon" aria-hidden="true"></i>
        <h3 class="empty-state-title">${t('profile.noDuels')}</h3>
        <p class="empty-state-message">${t('profile.noDuelsHint')}</p>
        <a href="#lobby" class="btn btn-primary btn-sm" data-route="lobby">${t('nav.lobby')}</a>
      </div>`;

    if (list) list.innerHTML = rows || '';
    const activity = document.getElementById('profile-activity-list');
    if (activity) activity.innerHTML = rows || empty;
  }

  renderProfile() {
    if (!this.profileUser) return;
    const user = this.profileUser;
    const stats = user.stats || {};
    const winRate = stats.total_duels > 0 ? Math.round((stats.wins / stats.total_duels) * 100) : 0;

    const avatar = document.getElementById('profile-avatar');
    if (avatar) avatar.src = user.avatar_url || '/assets/avatars/default.png?v=2';

    document.getElementById('profile-username').textContent = user.username;
    document.getElementById('profile-coins').textContent = this.app.formatNumber(user.coins ?? 0);
    document.getElementById('profile-join-date').textContent = user.created_at
      ? this.t('profile.joinedOn', { date: new Date(user.created_at).toLocaleDateString(this.app.i18n.lang === 'en' ? 'en-US' : this.app.i18n.lang, { year: 'numeric', month: 'short', day: 'numeric' }) })
      : '—';

    // Player ID chip + copy / add-friend
    const idChip = document.getElementById('profile-id');
    if (idChip) {
      const id = user.id ?? this.app.state.user?.id;
      idChip.innerHTML = `<i class="fa-solid fa-hashtag" aria-hidden="true"></i><span>${this.t('profile.playerId')}: ${id}</span>`;
      const btn = document.createElement('button');
      btn.type = 'button';
      btn.className = 'chip-action';
      btn.textContent = id === this.app.state.user?.id ? this.t('profile.copyId') : this.t('profile.addFriend');
      btn.addEventListener('click', (e) => {
        e.preventDefault();
        if (this.isSelf) {
          navigator.clipboard?.writeText(String(id)).then(() => this.app.ui.showToast('success', this.app.i18n.t('common.copied')));
        } else {
          this.app.chat?.send?.({ type: 'friend-add', id });
          this.app.ui.showToast('info', this.t('profile.addFriend'));
        }
      });
      idChip.append(btn);
    }

    // Level from XP (100 XP per level, shown as a chip)
    const levelChip = document.getElementById('profile-level');
    const xp = Number(user.xp || 0);
    if (levelChip && this.isSelf) {
      levelChip.hidden = false;
      levelChip.innerHTML = `<i class="fa-solid fa-star" aria-hidden="true"></i><span>${this.t('profile.level')} ${Math.floor(xp / 100) + 1} · ${xp} ${this.t('profile.xp')}</span>`;
    }
    const streakEl = document.getElementById('stat-streak');
    if (streakEl) streakEl.textContent = xp;

    // Equipped title next to name
    if (user.equipped_title) {
      document.getElementById('profile-title').innerHTML = `<span class="title-badge" style="border-color: ${this.app.getRarityColor(user.equipped_title.rarity)}">${this.escapeHtml(user.equipped_title.name)}</span>`;
    }

    // Hero win rate
    const heroRate = document.getElementById('profile-hero-rate');
    if (heroRate) {
      heroRate.querySelector('.profile-hero-rate-value').textContent = `${winRate}%`;
      heroRate.classList.toggle('good', winRate >= 50);
    }

    // Stats
    document.getElementById('stat-wins').textContent = stats.wins || 0;
    document.getElementById('stat-losses').textContent = stats.losses || 0;
    document.getElementById('stat-draws').textContent = stats.draws || 0;
    document.getElementById('stat-total').textContent = stats.total_duels || 0;
    document.getElementById('stat-winrate').textContent = `${winRate}%`;

    this.renderTitles(user.titles || [], user.equipped_title);
    this.renderDecksSummary();
  }

  renderTitles(titles, equipped) {
    const t = (k) => this.t(k);
    const equippedBox = document.getElementById('equipped-title-display');
    if (equipped) {
      equippedBox.innerHTML = `
        <div class="equipped-title-card" style="border-color: ${this.app.getRarityColor(equipped.rarity)}">
          <span class="title-icon-wrap"><i class="fa-solid fa-award" aria-hidden="true"></i></span>
          <div class="title-info">
            <h4>${this.escapeHtml(equipped.name)}</h4>
            <p>${this.escapeHtml(equipped.description || '')}</p>
          </div>
          <span class="title-badge">${t('common.equipped')}</span>
        </div>`;
    } else {
      equippedBox.innerHTML = `<div class="empty-inline">${t('profile.noTitle')}</div>`;
    }

    const ownedIds = new Set(titles.map((x) => x.id));
    const allTitles = this.app.state.titlesCache || [];
    const ownedFromAll = allTitles.filter((x) => ownedIds.has(x.id));
    const available = allTitles.filter((x) => !ownedIds.has(x.id));
    const ownedList = ownedFromAll.length ? ownedFromAll : titles;

    const card = (title, locked) => `
      <div class="title-card ${locked ? 'locked' : ''} ${title.id === equipped?.id ? 'equipped' : ''}" data-title-id="${title.id}" style="--rarity: ${this.app.getRarityColor(title.rarity)}">
        <div class="title-card-head">
          <span class="title-icon-wrap"><i class="fa-solid ${locked ? 'fa-lock' : 'fa-award'}" aria-hidden="true"></i></span>
          <span class="title-rarity">${this.getRarityName(title.rarity)}</span>
        </div>
        <h4>${this.escapeHtml(title.name)}</h4>
        <p>${this.escapeHtml(title.description || '')}</p>
        ${locked ? `<span class="title-state">${t('profile.locked')}</span>`
          : title.id === equipped?.id ? `<span class="title-state on">${t('common.equipped')}</span>`
          : `<button class="btn btn-primary btn-sm equip-title-btn" type="button" data-title-id="${title.id}">${t('common.equip')}</button>`}
      </div>`;

    document.getElementById('owned-titles-grid').innerHTML = ownedList.length
      ? ownedList.map((x) => card(x, false)).join('')
      : `<div class="empty-inline">${t('profile.ownedTitles')}: ${t('profile.noTitle')}</div>`;
    document.getElementById('available-titles-grid').innerHTML = available.length
      ? available.map((x) => card(x, true)).join('')
      : `<div class="empty-inline">${t('profile.locked')} — 0</div>`;

    document.querySelectorAll('.equip-title-btn').forEach((btn) => {
      btn.addEventListener('click', () => this.equipTitle(btn.dataset.titleId));
    });
  }

  getRarityName(rarity) {
    const names = { 1: 'Common', 2: 'Rare', 3: 'Super Rare', 4: 'Ultra Rare', 5: 'Secret Rare', 6: 'Legendary' };
    return names[rarity] || 'Common';
  }

  async equipTitle(titleId) {
    try {
      const result = await this.app.api.equipTitle(titleId);
      if (result.success) {
        this.app.ui.showToast('success', this.t('profile.titleEquipped'));
        await this.loadMyProfile();
      }
    } catch (error) {
      this.app.ui.showToast('error', error.message || this.t('toast.unexpectedError'));
    }
  }

  renderDecksSummary() {
    const container = document.getElementById('decks-summary');
    if (!container) return;
    container.innerHTML = `<div class="loading-dots"><span></span><span></span><span></span></div>`;
    this.app.api.getDecks().then((result) => {
      if (!result.success) return;
      const decks = result.decks || [];
      const t = (k) => this.t(k);
      if (!decks.length) {
        container.innerHTML = `
          <div class="empty-state">
            <i class="fa-solid fa-layer-group empty-state-icon" aria-hidden="true"></i>
            <h3 class="empty-state-title">${t('profile.noDecks')}</h3>
            <a href="#deck" class="btn btn-primary" data-route="deck">${t('profile.createFirstDeck')}</a>
          </div>`;
        return;
      }
      container.innerHTML = decks.map((deck) => {
        const main = Number(deck.main_count ?? deck.main_cards ?? 0);
        const extra = Number(deck.extra_count ?? deck.extra_cards ?? 0);
        const side = Number(deck.side_count ?? deck.side_cards ?? 0);
        const ready = main >= 40;
        return `
          <article class="deck-summary-card ${deck.is_active ? 'active' : ''}">
            <div class="deck-summary-top">
              <span class="deck-summary-icon"><i class="fa-solid fa-layer-group" aria-hidden="true"></i></span>
              <div class="deck-summary-info">
                <h4>${this.escapeHtml(deck.name)}</h4>
                <div class="deck-summary-counts">
                  <span class="count-pill main">${main}/60</span>
                  <span class="count-pill extra">${extra}/15</span>
                  <span class="count-pill side">${side}/15</span>
                  ${deck.is_active ? `<span class="count-pill on">${t('common.select')}</span>` : ''}
                  <span class="count-pill ${ready ? 'ok' : 'warn'}">${ready ? 'OK' : main}</span>
                </div>
              </div>
            </div>
            <div class="deck-summary-actions">
              <a href="#deck" class="btn btn-secondary btn-sm" data-route="deck">${t('common.view')}</a>
            </div>
          </article>`;
      }).join('');
      // open the selected deck in the builder
      container.querySelectorAll('.deck-summary-card').forEach((el, i) => {
        const d = decks[i];
        el.querySelector('[data-route="deck"]')?.addEventListener('click', (e) => {
          e.preventDefault();
          this.app.router.navigate(`#deck/${d.id}`);
        });
      });
    }).catch(() => {
      container.innerHTML = `<div class="empty-inline">${this.t('toast.pageFailed')}</div>`;
    });
  }

  async loadAccountSettings(user) {
    const slot = document.getElementById('account-settings-slot');
    if (!slot) return;
    const t = (k) => this.t(k);
    if (this.app.state.user?.isGuest || String(user.username || '').startsWith('Guest_')) {
      slot.innerHTML = `<div class="profile-note"><i class="fa-solid fa-circle-info" aria-hidden="true"></i><span>${t('profile.guestNote')}</span></div>`;
      return;
    }
    slot.innerHTML = `
      <section class="profile-panel account-panel">
        <div class="section-header"><h3><i class="fa-solid fa-gear" aria-hidden="true"></i>${t('profile.account')}</h3></div>
        <p class="form-help">${t('profile.accountHint')}</p>
        <form class="account-form" id="account-form" novalidate>
          <div class="account-grid">
            <div class="form-group">
              <label class="form-label" for="acc-email">${t('profile.emailOptional')}</label>
              <input class="form-input" type="email" id="acc-email" autocomplete="email" placeholder="you@example.com">
            </div>
            <div class="form-group">
              <label class="form-label" for="acc-pass">${t('profile.currentPassword')}</label>
              <input class="form-input" type="password" id="acc-pass" autocomplete="current-password" required>
            </div>
          </div>
          <button class="btn btn-primary" type="submit"><i class="fa-solid fa-floppy-disk" aria-hidden="true"></i>${t('profile.saveChanges')}</button>
        </form>
      </section>`;
    const emailInput = document.getElementById('acc-email');
    if (emailInput) emailInput.value = user.email || '';
    const form = document.getElementById('account-form');
    form?.addEventListener('submit', async (e) => {
      e.preventDefault();
      const pass = document.getElementById('acc-pass').value;
      if (!pass) { this.app.ui.showToast('error', t('profile.currentPassword')); return; }
      const btn = form.querySelector('button[type="submit"]');
      btn.disabled = true;
      try {
        await this.app.api.request('/profile/email', { method: 'PUT', body: { email: emailInput.value.trim(), password: pass } });
        this.app.ui.showToast('success', t('profile.saved'));
        document.getElementById('acc-pass').value = '';
      } catch (error) {
        this.app.ui.showToast('error', error.message || t('toast.unexpectedError'));
      } finally { btn.disabled = false; }
    });
  }

  switchTab(tab) {
    document.querySelectorAll('.profile-tabs .tab-btn[data-tab]').forEach((btn) => {
      const on = btn.dataset.tab === tab;
      btn.classList.toggle('active', on);
      btn.setAttribute('aria-selected', String(on));
    });
    document.querySelectorAll('.profile-content .tab-panel').forEach((panel) => {
      panel.classList.toggle('active', panel.id === `${tab}-panel`);
    });
  }

  openAvatarModal() {
    const container = document.getElementById('avatar-options');
    const avatars = [
      '/assets/avatars/default.png?v=2',
      '/assets/avatars/avatar1.svg',
      '/assets/avatars/avatar2.svg',
      '/assets/avatars/avatar3.svg',
      '/assets/avatars/avatar4.svg',
    ];
    const current = this.profileUser?.avatar_url || this.app.state.user?.avatar_url || avatars[0];
    this.selectedAvatar = current;
    container.innerHTML = avatars.map((avatar, index) => `
      <button type="button" role="radio" aria-checked="${avatar === current}" class="avatar-option ${avatar === current ? 'selected' : ''}" data-avatar="${avatar}">
        <img src="${avatar}" alt="Avatar ${index + 1}">
      </button>`).join('');
    container.querySelectorAll('.avatar-option').forEach((btn) => {
      btn.addEventListener('click', () => {
        container.querySelectorAll('.avatar-option').forEach((b) => { b.classList.remove('selected'); b.setAttribute('aria-checked', 'false'); });
        btn.classList.add('selected');
        btn.setAttribute('aria-checked', 'true');
        this.selectedAvatar = btn.dataset.avatar;
      });
    });
    const modal = document.getElementById('avatar-modal');
    modal.style.display = 'flex';
    modal.classList.add('open');
    modal.querySelector('.avatar-option.selected')?.focus();
  }

  closeAvatarModal() {
    const modal = document.getElementById('avatar-modal');
    if (!modal) return;
    modal.style.display = 'none';
    modal.classList.remove('open');
  }

  async saveAvatar() {
    if (!this.selectedAvatar) return;
    const btn = document.getElementById('save-avatar');
    btn.disabled = true;
    try {
      const result = await this.app.api.updateAvatar(this.selectedAvatar);
      if (result.success) {
        this.app.state.user.avatar_url = this.selectedAvatar;
        if (this.profileUser) this.profileUser.avatar_url = this.selectedAvatar;
        this.app.ui.updateUserDisplay(this.app.state.user);
        document.getElementById('profile-avatar').src = this.selectedAvatar;
        this.closeAvatarModal();
        this.app.ui.showToast('success', this.t('profile.avatarUpdated'));
      }
    } catch (error) {
      this.app.ui.showToast('error', error.message || this.t('toast.unexpectedError'));
    } finally { btn.disabled = false; }
  }

  escapeHtml(text) {
    if (text === null || text === undefined) return '';
    const div = document.createElement('div');
    div.textContent = String(text);
    return div.innerHTML;
  }
}

window.Profile = Profile;

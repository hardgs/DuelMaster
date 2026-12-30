// ============================================
   // UI - Common UI Utilities
   // ============================================

console.log('ui.js module executing...');

class UI {
  constructor(app) {
    this.app = app;
    this.toastContainer = document.getElementById('toast-container');
    this.modalOverlay = document.getElementById('modal-overlay');
    this.modalBody = document.getElementById('modal-body');
    this.loadingScreen = document.getElementById('loading-screen');
    this.loadingProgress = document.getElementById('loading-progress');
    this.cardTooltip = document.getElementById('card-tooltip');
    this.userDropdown = document.getElementById('user-dropdown');
    this.userMenuBtn = document.getElementById('user-menu-btn');
    this.mobileMenuBtn = document.getElementById('mobile-menu-btn');
    this.mainNav = document.querySelector('.main-nav');
    this.notifBtn = document.getElementById('notif-btn');
    this.notifDropdown = document.getElementById('notif-dropdown');
    this.notifBadge = document.getElementById('notif-badge');
    this.notifList = document.getElementById('notif-list');
    this.langBtn = document.getElementById('lang-btn');
    this.langDropdown = document.getElementById('lang-dropdown');
    this.musicBtn = document.getElementById('music-btn');
    // duel focus mode (header/bottom bars collapse into one button during duels)
    this.duelFab = document.getElementById('duel-fab');
    this.duelFabSheet = document.getElementById('duel-fab-sheet');
    this.returnDuelFab = document.getElementById('return-duel-fab');
    // notification history (survives toast dismissal)
    this.notifications = [];
    this.unread = 0;
    this._loadNotifications();

    this.setupEventListeners();
  }

  setupEventListeners() {
    // Duel menu FAB (focus mode)
    this.duelFab?.addEventListener('click', (e) => {
      e.stopPropagation();
      this.app.sound?.playSafe('click');
      this.toggleDuelFabSheet();
    });
    document.addEventListener('click', (e) => {
      if (!this.duelFabSheet?.contains(e.target) && !this.duelFab?.contains(e.target)) {
        this.closeDuelFabSheet();
      }
    });
    this.duelFabSheet?.addEventListener('click', (e) => {
      const item = e.target.closest('[data-dm-route]');
      if (item) {
        e.preventDefault();
        this.closeDuelFabSheet();
        this.app.router.navigate(item.dataset.dmRoute);
        return;
      }
      if (e.target.closest('#dm-sheet-return')) {
        this.closeDuelFabSheet();
        this.app.router.navigate('#duel/' + this.app.duel?.duelId);
        return;
      }
      if (e.target.closest('#dm-sheet-music')) {
        this.app.sound?.toggleBackgroundMusic();
        this.renderDuelFabSheet(); // refresh pressed state
        return;
      }
      if (e.target.closest('#dm-sheet-fs')) {
        this.closeDuelFabSheet();
        this.app.duel?.toggleFullscreen?.();
        return;
      }
      if (e.target.closest('#dm-sheet-lang')) {
        const langs = ['en', 'fa', 'ar'];
        const cur = this.app.i18n.lang;
        this.app.i18n.setLang(langs[(langs.indexOf(cur) + 1) % langs.length]);
        return;
      }
      if (e.target.closest('#dm-sheet-logout')) {
        this.closeDuelFabSheet();
        this.app.auth.logout();
        return;
      }
    });

    // Return-to-duel floating pill (shop / lobby / deck pages)
    this.returnDuelFab?.addEventListener('click', () => {
      if (!this.app.duel?.duelId) return;
      this.app.sound?.playSafe('click');
      this.app.router.navigate('#duel/' + this.app.duel.duelId);
    });

    // re-render the sheet when the language changes
    this.app.i18n?.onChange?.(() => this.renderDuelFabSheet());

    // Notifications bell
    this.notifBtn?.addEventListener('click', (e) => {
      e.stopPropagation();
      this.app.sound?.playSafe('click');
      this.toggleNotifDropdown();
    });

    // Bell: "Clear all" + per-item remove (delegated, survives re-render)
    document.getElementById('notif-clear-btn')?.addEventListener('click', (e) => {
      e.stopPropagation();
      this.app.sound?.playSafe('click');
      this.clearNotifications();
    });
    this.notifList?.addEventListener('click', (e) => {
      const btn = e.target.closest('.notif-item-remove');
      if (!btn) return;
      e.stopPropagation();
      const idx = Number(btn.dataset.idx);
      if (Number.isInteger(idx) && idx >= 0 && idx < this.notifications.length) {
        this.notifications.splice(idx, 1);
        this._saveNotifications();
        this.renderNotificationList();
      }
    });

    // Language switcher
    this.langBtn?.addEventListener('click', (e) => {
      e.stopPropagation();
      this.app.sound?.playSafe('click');
      this.langDropdown?.classList.toggle('open');
    });
    this.langDropdown?.querySelectorAll('.lang-option').forEach((opt) => {
      opt.addEventListener('click', () => {
        const lang = opt.dataset.lang;
        this.closeLangDropdown();
        this.app.i18n?.setLang(lang);
      });
    });

    // Music toggle
    this.musicBtn?.addEventListener('click', (e) => {
      e.stopPropagation();
      this.app.sound?.toggleBackgroundMusic();
    });

    // ONE global panel (duel log / rooms / friends) — header button, works on every page
    document.getElementById('global-panel-btn')?.addEventListener('click', (e) => {
      e.stopPropagation();
      this.app.sound?.playSafe('click');
      this.app.globalPanel?.open();
    });

    // Close notif/lang dropdowns on outside click
    document.addEventListener('click', (e) => {
      if (!this.notifDropdown?.contains(e.target) && !this.notifBtn?.contains(e.target)) {
        this.notifDropdown?.classList.remove('open');
      }
      if (!this.langDropdown?.contains(e.target) && !this.langBtn?.contains(e.target)) {
        this.langDropdown?.classList.remove('open');
      }
    });

    // User dropdown
    this.userMenuBtn?.addEventListener('click', (e) => {
      e.stopPropagation();
      this.app.sound?.playSafe('click');
      this.toggleUserDropdown();
    });
    
    document.addEventListener('click', (e) => {
      if (!this.userDropdown?.contains(e.target) && !this.userMenuBtn?.contains(e.target)) {
        this.closeUserDropdown();
      }
    });
    
    // Mobile menu
    this.mobileMenuBtn?.addEventListener('click', () => {
      this.app.sound?.playSafe('click');
      this.toggleMobileMenu();
    });
    
    // Logout button
    document.getElementById('logout-btn')?.addEventListener('click', () => {
      this.app.sound?.playSafe('click');
      this.app.auth.logout();
    });
    
    // Modal close
    document.getElementById('modal-close')?.addEventListener('click', () => {
      this.app.sound?.playSafe('click');
      this.closeModal();
    });
    
    this.modalOverlay?.addEventListener('click', (e) => {
      if (e.target === this.modalOverlay) {
        this.app.sound?.playSafe('click');
        this.closeModal();
      }
    });
    
    // Keyboard shortcuts
    document.addEventListener('keydown', (e) => {
      if (e.key === 'Escape') {
        this.closeModal();
        this.closeUserDropdown();
        this.closeMobileMenu();
      }
    });
    
    // Navigation links - add hover sound
    document.addEventListener('mouseover', (e) => {
      const link = e.target.closest('[data-route], .nav-btn, .btn, button');
      if (link && !link.dataset.soundHoverAdded) {
        link.dataset.soundHoverAdded = 'true';
        link.addEventListener('mouseenter', () => this.app.sound?.playSafe('hover', { volume: 0.3 }));
      }
    });
    
    // Navigation links - add click sound
    document.addEventListener('click', (e) => {
      const link = e.target.closest('[data-route]');
      if (link) {
        e.preventDefault();
        this.app.sound?.playSafe('click');
        const route = link.dataset.route;
        if (route.startsWith('#')) {
          this.app.router.navigate(route);
        } else {
          this.app.router.navigate('#' + route);
        }
      }
      
      // Button click sounds
      const btn = e.target.closest('button:not([data-route])');
      if (btn && !btn.classList.contains('modal-close') && !btn.classList.contains('toast-close')) {
        this.app.sound?.playSafe('click');
      }
    });
  }
  
  // ============================================
  // Loading Screen
  // ============================================
  
  // The overlay only appears if loading takes longer than ~250ms (instant page switches used to flash it)
  showLoading(text = 'Loading...', progress = null, immediate = false) {
    clearTimeout(this._loadingTimer);
    const show = () => {
      this.loadingScreen.style.display = 'flex';
      this.loadingScreen.querySelector('.loading-text').textContent = text;
      if (progress !== null) this.loadingProgress.style.width = `${progress}%`;
    };
    if (immediate || this.loadingScreen.style.display === 'flex') show();
    else this._loadingTimer = setTimeout(show, 250);
  }
  
  hideLoading() {
    clearTimeout(this._loadingTimer);
    this.loadingScreen.style.display = 'none';
  }
  
  updateLoadingProgress(progress) {
    this.loadingProgress.style.width = `${progress}%`;
  }
  
  // ============================================
  // Toasts — rebuilt: capped, deduped, pausable,
  // with lifetime bar, smooth removal and swipe-to-dismiss.
  // ============================================

  static get TOAST_LIMIT() { return 4; }

  showToast(type, title, message = '', duration = 4000) {
    if (!this.toastContainer) return null;
    // Server messages arrive in English: translate them for fa / ar
    const _lang = this.app.i18n?.lang;
    if (_lang && _lang !== 'en' && window.translateServerMsg) {
      title = window.translateServerMsg(title, _lang);
      message = window.translateServerMsg(message, _lang);
    }
    type = ['success', 'error', 'warning', 'info'].includes(type) ? type : 'info';
    // errors stay much longer — they matter most
    const defaultDur = type === 'error' ? 8000 : type === 'warning' ? 6000 : 4500;
    duration = Math.max(2000, Number(duration) || defaultDur);

    // Play sound based on toast type
    const soundMap = { success: 'success', error: 'error', warning: 'notification', info: 'notification' };
    this.app.sound?.playSafe(soundMap[type] || 'notification');

    // Store in notification history (the bell keeps what toasts let go)
    this.pushNotification(type, title, message);

    // Dedupe: same type+title+message within 2s -> just refresh the existing one
    const key = `${type}|${title}|${message}`;
    const now = Date.now();
    if (!this._recentToasts) this._recentToasts = new Map();
    for (const [k, rec] of this._recentToasts) {
      if (now - rec.at > 2000) this._recentToasts.delete(k);
    }
    const dupe = this._recentToasts.get(key);
    if (dupe && dupe.el.isConnected) {
      dupe.at = now;
      this._refreshToastTimer(dupe.el, duration);
      return dupe.el;
    }

    // Cap: never more than TOAST_LIMIT on screen — dismiss the oldest
    const live = [...this.toastContainer.querySelectorAll('.toast:not(.leaving)')];
    while (live.length >= UI.TOAST_LIMIT) {
      const oldest = live.shift();
      this.removeToast(oldest);
    }

    const toast = document.createElement('div');
    toast.className = `toast toast-${type}`;
    toast.setAttribute('role', type === 'error' ? 'alert' : 'status');
    toast.innerHTML = `
      <div class="toast-icon" aria-hidden="true">
        ${this.getToastIcon(type)}
      </div>
      <div class="toast-content">
        <div class="toast-title">${this.escapeHtml(title)}</div>
        ${message ? `<div class="toast-message">${this.escapeHtml(message)}</div>` : ''}
        <div class="toast-pin-hint">${this.app.i18n?.t('toast.pinHint') || 'Pinned — click again to resume'}</div>
      </div>
      <button class="toast-close" aria-label="${this.app.i18n?.t('ui.dismiss') || 'Dismiss'}"><i class="fa-solid fa-xmark" aria-hidden="true"></i></button>
      <div class="toast-progress" style="animation-duration:${duration}ms"></div>
    `;

    // IMPORTANT: clicking the toast body (or its icon) must NOT remove it.
    // First click pins it (timer pauses); second click resumes the countdown.
    toast.addEventListener('click', (e) => {
      // explicit dismiss: the X (or anything inside it) removes the toast
      if (e.target.closest('.toast-close')) {
        e.preventDefault();
        e.stopPropagation();
        this.app.sound?.playSafe('click');
        this.removeToast(toast);
        return;
      }
      toast.classList.toggle('pinned');
      if (toast.classList.contains('pinned')) {
        this._pauseToastTimer(toast);
      } else {
        this._resumeToastTimer(toast);
      }
    });

    this.toastContainer.appendChild(toast);
    this._recentToasts.set(key, { at: now, el: toast });
    this._armToastTimer(toast, duration);
    this._bindToastGestures(toast);

    return toast;
  }

  getToastIcon(type) {
    const icons = {
      success: '<i class="fa-solid fa-check" aria-hidden="true"></i>',
      error: '<i class="fa-solid fa-circle-xmark" aria-hidden="true"></i>',
      warning: '<i class="fa-solid fa-triangle-exclamation" aria-hidden="true"></i>',
      info: '<i class="fa-solid fa-circle-info" aria-hidden="true"></i>',
    };
    return icons[type] || icons.info;
  }

  // timer that pauses while the pointer rests on the toast
  _armToastTimer(toast, duration) {
    this._refreshToastTimer(toast, duration);
    if (!toast._hoverBound) {
      toast._hoverBound = true;
      toast.addEventListener('mouseenter', () => this._pauseToastTimer(toast));
      toast.addEventListener('mouseleave', () => this._resumeToastTimer(toast));
    }
  }

  _refreshToastTimer(toast, duration) {
    clearTimeout(toast._timer);
    toast._remaining = duration;
    toast._startedAt = Date.now();
    const bar = toast.querySelector('.toast-progress');
    if (bar) {
      bar.style.animation = 'none';
      void bar.offsetHeight; // restart the CSS timer animation
      bar.style.animation = `toastTimer ${duration}ms linear forwards`;
    }
    toast._timer = setTimeout(() => this.removeToast(toast), duration);
  }

  _pauseToastTimer(toast) {
    clearTimeout(toast._timer);
    toast._remaining -= Date.now() - toast._startedAt;
    const bar = toast.querySelector('.toast-progress');
    if (bar) bar.style.animationPlayState = 'paused';
  }

  _resumeToastTimer(toast) {
    if (toast._leaving) return;
    toast._startedAt = Date.now();
    const bar = toast.querySelector('.toast-progress');
    if (bar) bar.style.animationPlayState = 'running';
    toast._timer = setTimeout(() => this.removeToast(toast), Math.max(400, toast._remaining));
  }

  _bindToastGestures(toast) {
    let startX = 0, startY = 0, dx = 0, tracking = false;
    toast.addEventListener('touchstart', (e) => {
      if (e.touches.length !== 1) return;
      tracking = true;
      startX = e.touches[0].clientX;
      startY = e.touches[0].clientY;
      toast.style.transition = 'none';
    }, { passive: true });
    toast.addEventListener('touchmove', (e) => {
      if (!tracking) return;
      dx = e.touches[0].clientX - startX;
      const dy = Math.abs(e.touches[0].clientY - startY);
      if (dy > Math.abs(dx)) return; // vertical scroll wins
      toast.style.transform = `translateX(${dx}px)`;
      toast.style.opacity = String(Math.max(0.35, 1 - Math.abs(dx) / 220));
    }, { passive: true });
    toast.addEventListener('touchend', () => {
      if (!tracking) return;
      tracking = false;
      toast.style.transition = '';
      if (Math.abs(dx) > 80) {
        this.app.sound?.playSafe('click');
        this.removeToast(toast);
      } else {
        toast.style.transform = '';
        toast.style.opacity = '';
      }
      dx = 0;
    }, { passive: true });
  }

  removeToast(toast) {
    if (!toast || toast._leaving || !toast.isConnected) return;
    toast._leaving = true;
    clearTimeout(toast._timer);

    // pin current box size, then transition to a collapsed state so the
    // remaining toasts glide up instead of jumping
    toast.style.height = `${toast.offsetHeight}px`;
    toast.style.pointerEvents = 'none';
    toast.classList.add('leaving');

    requestAnimationFrame(() => {
      toast.style.transition =
        'height .24s cubic-bezier(.4,0,.2,1), margin-top .24s cubic-bezier(.4,0,.2,1), padding .24s cubic-bezier(.4,0,.2,1), opacity .2s ease, transform .2s ease';
      toast.style.height = '0px';
      toast.style.marginTop = '0px';
      toast.style.paddingTop = '0px';
      toast.style.paddingBottom = '0px';
      toast.style.borderWidth = '0px';
      toast.style.opacity = '0';
      toast.style.transform = 'translateY(-6px) scale(0.98)';
    });

    setTimeout(() => {
      toast.remove();
      if (this.toastContainer && !this.toastContainer.querySelector('.toast')) {
        this._recentToasts?.clear();
      }
    }, 280);
  }

  // ============================================
  // Notification Center — the bell keeps a history
  // of every toast, so a dismissed notification is
  // never lost ("clicked and it removed" is fixed:
  // only the × removes the toast, and the bell keeps it).
  // ============================================

  static get NOTIF_LIMIT() { return 30; }

  _loadNotifications() {
    try {
      const raw = JSON.parse(localStorage.getItem('dm_notifications') || '[]');
      if (Array.isArray(raw)) {
        this.notifications = raw.slice(0, UI.NOTIF_LIMIT);
        this.unread = Number(localStorage.getItem('dm_notif_unread') || 0);
      }
    } catch (e) { /* ignore */ }
    if (document.readyState !== 'loading') this._updateNotifBadge();
    else document.addEventListener('DOMContentLoaded', () => this._updateNotifBadge());
  }

  _saveNotifications() {
    try {
      localStorage.setItem('dm_notifications', JSON.stringify(this.notifications.slice(0, UI.NOTIF_LIMIT)));
      localStorage.setItem('dm_notif_unread', String(this.unread));
    } catch (e) { /* ignore */ }
  }

  pushNotification(type, title, message = '') {
    this.notifications.unshift({
      type, title, message, at: Date.now(), read: false,
    });
    if (this.notifications.length > UI.NOTIF_LIMIT) this.notifications.length = UI.NOTIF_LIMIT;
    this.unread++;
    this._saveNotifications();
    this._updateNotifBadge();
    if (this.notifDropdown?.classList.contains('open')) this.renderNotificationList();
  }

  _updateNotifBadge() {
    if (!this.notifBadge) return;
    if (this.unread > 0) {
      this.notifBadge.style.display = 'flex';
      this.notifBadge.textContent = this.unread > 9 ? '9+' : String(this.unread);
    } else {
      this.notifBadge.style.display = 'none';
    }
    this.notifBtn?.classList.toggle('has-unread', this.unread > 0);
  }

  toggleNotifDropdown() {
    const open = this.notifDropdown.classList.toggle('open');
    if (open) {
      this.renderNotificationList();
      // open the bell -> everything counts as read
      this.unread = 0;
      this._saveNotifications();
      this._updateNotifBadge();
    }
  }

  renderNotificationList() {
    if (!this.notifList) return;
    const t = (k) => this.app.i18n?.t(k) || k;
    if (!this.notifications.length) {
      this.notifList.innerHTML = `
        <div class="notif-empty">
          <i class="fa-solid fa-bell-slash" aria-hidden="true"></i>
          <p>${t('bell.empty')}</p>
        </div>`;
      return;
    }
    const icons = { success: 'fa-check', error: 'fa-circle-xmark', warning: 'fa-triangle-exclamation', info: 'fa-circle-info' };
    this.notifList.innerHTML = this.notifications.map((n, i) => `
      <div class="notif-item notif-${n.type}">
        <span class="notif-item-icon"><i class="fa-solid ${icons[n.type] || 'fa-circle-info'}" aria-hidden="true"></i></span>
        <span class="notif-item-body">
          <span class="notif-item-title">${this.escapeHtml(n.title)}</span>
          ${n.message ? `<span class="notif-item-msg">${this.escapeHtml(n.message)}</span>` : ''}
          <span class="notif-item-time">${this.formatDate(new Date(n.at).toISOString())}</span>
        </span>
        <button type="button" class="notif-item-remove" data-idx="${i}" aria-label="${t('bell.remove')}"><i class="fa-solid fa-xmark" aria-hidden="true"></i></button>
      </div>`).join('');
  }

  clearNotifications() {
    this.notifications = [];
    this.unread = 0;
    this._saveNotifications();
    this._updateNotifBadge();
    this.renderNotificationList();
  }

  closeLangDropdown() {
    this.langDropdown?.classList.remove('open');
  }

  // ============================================
  // Card Details — the big "how do I see card info" view.
  // Opens on tap/click of ANY card anywhere in the app.
  // ============================================

  showCardDetails(card, options = {}) {
    if (!card) return;
    const i18n = this.app.i18n;
    const t = (k, p) => i18n?.t(k, p) || k;
    const imageUrl = this.app.getCardImageUrl(card, 'normal');
    const typeColor = this.app.getTypeColor(card.type);
    const name = i18n?.cardName(card) || card.name || '';
    const desc = i18n?.cardDesc(card) || card.desc || '';
    const race = card.race ? (i18n?.raceText(card.race) || card.race) : null;
    const attribute = card.attribute ? (i18n?.attributeText(card.attribute) || card.attribute) : null;
    const rarity = card.rarity ? (i18n?.rarityText(card.rarity) || '') : '';
    const isMonster = card.type?.includes('Monster');
    const scripted = this.app.isScriptedCard?.(card.id || card.cardId);

    const stats = [];
    if (isMonster) {
      if (card.level) stats.push(`<div class="cd-stat"><span class="cd-stat-label">${t('cards.level')}</span><span class="cd-stat-value">${card.level}<i class="fa-solid fa-star cd-star" aria-hidden="true"></i></span></div>`);
      if (card.linkval) stats.push(`<div class="cd-stat"><span class="cd-stat-label">${t('cards.link')}</span><span class="cd-stat-value">${card.linkval}</span></div>`);
      stats.push(`<div class="cd-stat atk"><span class="cd-stat-label">${t('cards.atk')}</span><span class="cd-stat-value">${card.atk ?? '?'}</span></div>`);
      stats.push(`<div class="cd-stat def"><span class="cd-stat-label">${t('cards.def')}</span><span class="cd-stat-value">${card.def ?? (card.linkval != null ? '—' : '?')}</span></div>`);
    }

    const content = `
      <div class="card-details" style="--cd-accent: ${typeColor}">
        <div class="cd-layout">
          <div class="cd-art">
            <div class="cf-modal">${new CardFace(card, this.app.i18n).svg(true)}</div>
            ${scripted ? `<div class="cd-scripted-badge"><i class="fa-solid fa-bolt" aria-hidden="true"></i>${t('cards.scripted')}</div>` : ''}
          </div>
          <div class="cd-info">
            <h3 class="cd-name">${this.escapeHtml(name)}</h3>
            <div class="cd-meta">
              <span class="cd-type" style="border-color: ${typeColor}">${this.escapeHtml(i18n?.typeText(card) || card.human_readable_type || card.type || '')}</span>
              ${attribute ? `<span class="cd-attr">${this.escapeHtml(attribute)}</span>` : ''}
              ${race ? `<span class="cd-race">${this.escapeHtml(race)}</span>` : ''}
              ${rarity ? `<span class="cd-rarity" style="color: ${this.app.getRarityColor(card.rarity)}">${this.escapeHtml(rarity)}</span>` : ''}
            </div>
            ${stats.length ? `<div class="cd-stats">${stats.join('')}</div>` : ''}
            ${desc ? `
              <div class="cd-desc-wrap">
                <div class="cd-desc-label">${t('cards.effect')}</div>
                <p class="cd-desc" dir="auto">${this.escapeHtml(desc)}</p>
              </div>` : ''}
          </div>
        </div>
      </div>
    `;

    this.openModal(content, { class: 'card-details-modal' });
  }
  
  // ============================================
  // Modals
  // ============================================
  
  openModal(content, options = {}) {
    this.modalBody.innerHTML = content;
    this.modalOverlay.style.display = 'flex';
    this.modalOverlay.setAttribute('aria-hidden', 'false');
    this.modalOverlay.classList.toggle('wide-modal', !!options.class);
    this.modalOverlay.dataset.modalKind = options.class || '';

    // Play modal open sound
    this.app.sound?.playSafe('modal-open');
    
    // Focus trap
    const focusable = this.modalOverlay.querySelectorAll(
      'button, [href], input, select, textarea, [tabindex]:not([tabindex="-1"])'
    );
    if (focusable.length > 0) {
      focusable[0].focus();
    }
    
    return new Promise((resolve) => {
      this._modalResolve = resolve;
    });
  }
  
  closeModal() {
    this.modalOverlay.style.display = 'none';
    this.modalOverlay.setAttribute('aria-hidden', 'true');
    this.modalOverlay.classList.remove('wide-modal');
    delete this.modalOverlay.dataset.modalKind;
    this.modalBody.innerHTML = '';
    
    // Play modal close sound
    this.app.sound?.playSafe('modal-close');
    
    if (this._modalResolve) {
      this._modalResolve();
      this._modalResolve = null;
    }
  }
  
  // ============================================
  // User Dropdown
  // ============================================
  
  toggleUserDropdown() {
    const isOpen = this.userDropdown.classList.toggle('open');
    this.userMenuBtn.setAttribute('aria-expanded', isOpen);
    this.userDropdown.setAttribute('aria-hidden', !isOpen);
  }
  
  closeUserDropdown() {
    this.userDropdown.classList.remove('open');
    this.userMenuBtn.setAttribute('aria-expanded', 'false');
    this.userDropdown.setAttribute('aria-hidden', 'true');
  }
  
  updateUserDisplay(user) {
    const coinCount = document.getElementById('coin-count');
    const usernameDisplay = document.getElementById('username-display');
    const userAvatar = document.getElementById('user-avatar');
    const headerUser = document.getElementById('header-user');
    
    if (coinCount) coinCount.textContent = this.app.formatNumber(user.coins);
    if (usernameDisplay) usernameDisplay.textContent = user.username;
    if (userAvatar) userAvatar.src = user.avatar_url || '/assets/avatars/default.png?v=2';
    if (headerUser) headerUser.style.display = 'flex';
    window.DMMatch?.header();
  }
  
  clearUserDisplay() {
    const headerUser = document.getElementById('header-user');
    if (headerUser) headerUser.style.display = 'none';
  }
  
  // ============================================
  // Mobile Menu
  // ============================================
  
  toggleMobileMenu() {
    const isOpen = this.mainNav.classList.toggle('mobile-open');
    this.mobileMenuBtn.setAttribute('aria-expanded', isOpen);
  }
  
  closeMobileMenu() {
    this.mainNav.classList.remove('mobile-open');
    this.mobileMenuBtn.setAttribute('aria-expanded', 'false');
  }

  // ============================================
  // Duel focus mode (FAB) + live-duel resume
  // ============================================

  // Page modals are rendered inside .main-content — but that element has
  // z-index: 1 and creates a stacking context, so on phones the fixed bottom
  // bar (z 400) covered every inline modal and intercepted its taps.
  // Hoisting them to <body> puts them back under the global z ladder.
  liftModalsToBody() {
    document.querySelectorAll('body > .modal-overlay').forEach((el) => {
      if (el.id !== 'modal-overlay') el.remove(); // stale copy from a previous page
    });
    document.querySelectorAll('#main-content .modal-overlay').forEach((el) => document.body.appendChild(el));
  }

  // Called on every route change and duel state change.
  updateDuelFocus(route = null) {
    const r = route ?? (this.app.router?.getCurrentRoute?.() || '');
    const inDuel = r.startsWith('#duel');
    const live = !!(this.app.duel?.duelId && this.app.duel?.duelState && !this.app.duel.duelState.ended);

    // during a duel the header/bottom bars are replaced by the single FAB button
    if (this.duelFab) this.duelFab.hidden = !inDuel;
    if (!inDuel) this.closeDuelFabSheet();

    // on other pages show the floating "return to duel" pill while a duel is alive
    if (this.returnDuelFab) {
      this.returnDuelFab.hidden = inDuel || !live;
      this.returnDuelFab.classList.toggle('pulse', live);
    }
  }

  toggleDuelFabSheet() {
    const open = this.duelFabSheet.hidden;
    if (open) this.renderDuelFabSheet();
    this.duelFabSheet.hidden = !open;
    this.duelFab.setAttribute('aria-expanded', String(open));
    this.duelFab.classList.toggle('open', open);
  }

  closeDuelFabSheet() {
    if (!this.duelFabSheet) return;
    this.duelFabSheet.hidden = true;
    this.duelFab?.setAttribute('aria-expanded', 'false');
    this.duelFab?.classList.remove('open');
  }

  renderDuelFabSheet() {
    if (!this.duelFabSheet) return;
    const t = (k) => this.app.i18n.t(k);
    const live = !!(this.app.duel?.duelId && this.app.duel?.duelState && !this.app.duel.duelState.ended);
    const user = this.app.state.user;
    const musicOn = this.app.sound?.bgMusicEnabled ?? false;
    const curLang = this.app.i18n.meta();
    const fsOn = !!this.app.duel?.isFullscreen?.();
    const nav = [
      ['#lobby', 'fa-house', 'nav.lobby'],
      ['#deck', 'fa-layer-group', 'nav.deck'],
      ['#shop', 'fa-store', 'nav.shop'],
      ['#learn', 'fa-graduation-cap', 'nav.learn'],
      ['#profile', 'fa-user', 'nav.profile'],
      ['#history', 'fa-clock-rotate-left', 'menu.history'],
    ];
    this.duelFabSheet.innerHTML = `
      <div class="dm-sheet-user">
        <img src="${user?.avatar_url || '/assets/avatars/default.png?v=2'}" alt="">
        <div><b>${this.escapeHtml?.(user?.username || '') || (user?.username || '')}</b><span><i class="fa-solid fa-coins"></i> ${user?.coins ?? 0}</span></div>
      </div>
      ${live ? `<button type="button" class="dm-sheet-item dm-sheet-return" id="dm-sheet-return"><i class="fa-solid fa-khanda"></i><span>${t('duel.returnToDuel')}</span><span class="dm-live-dot"></span></button>` : ''}
      ${nav.map(([route, icon, key]) => `<button type="button" class="dm-sheet-item" data-dm-route="${route}"><i class="fa-solid ${icon}"></i><span>${t(key)}</span></button>`).join('')}
      <hr>
      <div class="dm-sheet-row">
        <button type="button" class="dm-sheet-item ${musicOn ? 'on' : ''}" id="dm-sheet-music"><i class="fa-solid ${musicOn ? 'fa-volume-high' : 'fa-volume-xmark'}"></i><span>${t(musicOn ? 'music.on' : 'music.off')}</span></button>
        <button type="button" class="dm-sheet-item" id="dm-sheet-fs"><i class="fa-solid ${fsOn ? 'fa-compress' : 'fa-expand'}"></i><span>${t(fsOn ? 'duel.exitFullscreen' : 'duel.fullscreen')}</span></button>
        <button type="button" class="dm-sheet-item" id="dm-sheet-lang"><i class="fa-solid fa-globe"></i><span>${curLang.flag} ${curLang.label}</span></button>
      </div>
      <button type="button" class="dm-sheet-item dm-sheet-danger" id="dm-sheet-logout"><i class="fa-solid fa-arrow-right-from-bracket"></i><span>${t('menu.logout')}</span></button>`;
  }
  
  // Shows / hides the "live PvP offline" note on pages that need the socket (lobby).
  refreshLiveStatus() {
    const offline = !!this.app.ws?.offline;
    document.querySelectorAll('[data-live-note]').forEach((el) => { el.hidden = !offline; });
    document.body.classList.toggle('live-offline', offline);
  }

  // ============================================
  // Card Tooltip
  // ============================================
  
  showCardTooltip(card, x, y) {
    if (!card) return;
    
    const imageUrl = this.app.getCardImageUrl(card, 'normal');
    const typeColor = this.app.getTypeColor(card.type);
    
    this.cardTooltip.innerHTML = `
      <div class="cf-modal">${new CardFace(card, this.app.i18n).svg(true)}</div>
      <div class="card-tooltip-info">
        <div class="card-tooltip-name" style="border-left: 3px solid ${typeColor}">${this.escapeHtml(card.name)}</div>
        <div class="card-tooltip-type">${this.escapeHtml(card.human_readable_type || card.type)}</div>
        ${card.is_monster ? `
          <div class="card-tooltip-stats">
            <span>ATK/${card.atk ?? '?'}</span>
            <span>DEF/${card.def ?? '?'}</span>
            ${card.level ? `<span>Level ${card.level}</span>` : ''}
          </div>
        ` : ''}
        ${card.desc ? `<div class="card-tooltip-desc">${this.escapeHtml(card.desc)}</div>` : ''}
      </div>
    `;
    
    // Position tooltip — measured, clamped to the viewport (small screens included)
    this.cardTooltip.style.display = 'block';
    this.cardTooltip.style.left = '0px';
    this.cardTooltip.style.top = '0px';
    this.cardTooltip.classList.add('visible');

    const rect = this.cardTooltip.getBoundingClientRect();
    const margin = 10;
    const vw = window.innerWidth;
    const vh = window.innerHeight;

    let left = x + 14;
    let top = y + 14;

    // flip horizontally if it would overflow
    if (left + rect.width + margin > vw) {
      left = x - rect.width - 14;
    }
    if (left < margin) left = Math.max(margin, (vw - rect.width) / 2);

    // flip vertically if it would overflow
    if (top + rect.height + margin > vh) {
      top = y - rect.height - 14;
    }
    if (top < margin) top = margin;

    this.cardTooltip.style.left = `${Math.round(left)}px`;
    this.cardTooltip.style.top = `${Math.round(top)}px`;
  }
  
  hideCardTooltip() {
    this.cardTooltip.classList.remove('visible');
    setTimeout(() => {
      this.cardTooltip.style.display = 'none';
    }, 200);
  }
  
  // ============================================
  // Confirm Dialog
  // ============================================
  
  confirm(title, message, confirmText = 'Confirm', cancelText = 'Cancel', type = 'warning') {
    return new Promise((resolve) => {
      const content = `
        <div class="modal-header">
          <h2 class="modal-title">${this.escapeHtml(title)}</h2>
        </div>
        <div class="modal-body">
          <p>${this.escapeHtml(message)}</p>
        </div>
        <div class="modal-footer">
          <button class="btn btn-secondary" data-result="false">${this.escapeHtml(cancelText)}</button>
          <button class="btn btn-${type === 'danger' ? 'danger' : 'primary'}" data-result="true">${this.escapeHtml(confirmText)}</button>
        </div>
      `;
      
      this.openModal(content).then(() => {});
      
      this.modalBody.querySelectorAll('[data-result]').forEach(btn => {
        btn.addEventListener('click', () => {
          const result = btn.dataset.result === 'true';
          this.closeModal();
          resolve(result);
        });
      });
    });
  }
  
  // ============================================
  // Prompt Dialog
  // ============================================
  
  prompt(title, message, inputType = 'text', defaultValue = '') {
    return new Promise((resolve) => {
      const content = `
        <div class="modal-header">
          <h2 class="modal-title">${this.escapeHtml(title)}</h2>
        </div>
        <div class="modal-body">
          <p>${this.escapeHtml(message)}</p>
          <div class="form-group" style="margin-top: 1rem;">
            <input type="${inputType}" id="prompt-input" class="form-input" value="${this.escapeHtml(defaultValue)}" autofocus>
          </div>
        </div>
        <div class="modal-footer">
          <button class="btn btn-secondary" data-result="cancel">Cancel</button>
          <button class="btn btn-primary" data-result="ok">OK</button>
        </div>
      `;
      
      this.openModal(content).then(() => {
        const input = document.getElementById('prompt-input');
        input.focus();
        input.select();
      });
      
      this.modalBody.querySelectorAll('[data-result]').forEach(btn => {
        btn.addEventListener('click', () => {
          const input = document.getElementById('prompt-input');
          if (btn.dataset.result === 'ok') {
            this.closeModal();
            resolve(input.value);
          } else {
            this.closeModal();
            resolve(null);
          }
        });
      });
    });
  }
  
  // ============================================
  // Utility
  // ============================================
  
  escapeHtml(text) {
    if (!text) return '';
    const div = document.createElement('div');
    div.textContent = text;
    return div.innerHTML;
  }
  
  formatNumber(num) {
    return this.app.formatNumber(num);
  }
  
  formatDate(dateString) {
    return this.app.formatDate(dateString);
  }
  
  getCardImageUrl(card, size = 'normal') {
    return this.app.getCardImageUrl(card, size);
  }
  
  getRarityColor(rarity) {
    return this.app.getRarityColor(rarity);
  }
  
  getTypeColor(type) {
    return this.app.getTypeColor(type);
  }
  
  // Debounce utility
  debounce(fn, delay) {
    let timeoutId;
    return (...args) => {
      clearTimeout(timeoutId);
      timeoutId = setTimeout(() => fn(...args), delay);
    };
  }
  
  // Throttle utility
  throttle(fn, limit) {
    let inThrottle;
    return (...args) => {
      if (!inThrottle) {
        fn(...args);
        inThrottle = true;
        setTimeout(() => inThrottle = false, limit);
      }
    };
  }
  
  // Create element with attributes
  createElement(tag, attributes = {}, children = []) {
    const element = document.createElement(tag);
    for (const [key, value] of Object.entries(attributes)) {
      if (key === 'class') {
        element.className = value;
      } else if (key === 'style' && typeof value === 'object') {
        Object.assign(element.style, value);
      } else if (key.startsWith('data-')) {
        element.setAttribute(key, value);
      } else {
        element[key] = value;
      }
    }
    for (const child of children) {
      if (typeof child === 'string') {
        element.appendChild(document.createTextNode(child));
      } else {
        element.appendChild(child);
      }
    }
    return element;
  }
}

// Expose to window
window.UI = UI;

// ============================================
// GlobalPanel — ONE global drawer, reachable from every page (header button)
// and from the duel (scroll button). Minimizes the duel log into a single
// shared place:  Log (live duel log) / Rooms (open rooms) / Friends (invites).
// ============================================

class GlobalPanel {
  constructor(app) {
    this.app = app;
    this.tab = 'log';
    this.open = this.open.bind(this);
    this.close = this.close.bind(this);
    this._onKey = (e) => { if (e.key === 'Escape' && this.isOpen) this.close(); };
  }

  t(key, params) { return this.app.i18n.t(key, params); }

  ensure() {
    if (this.el) return;
    const el = document.createElement('div');
    el.className = 'global-panel';
    el.id = 'global-panel';
    el.hidden = true;
    el.innerHTML = `
      <div class="gp-backdrop" data-gp-close></div>
      <aside class="gp-drawer" role="dialog" aria-label="${this.t('panel.title')}">
        <div class="gp-head">
          <h3><i class="fa-solid fa-scroll"></i> ${this.t('panel.title')}</h3>
          <button class="gp-close" data-gp-close aria-label="${this.t('common.close')}"><i class="fa-solid fa-xmark"></i></button>
        </div>
        <div class="gp-tabs">
          <button class="gp-tab" data-gp-tab="log"><i class="fa-solid fa-scroll"></i> ${this.t('panel.log')}</button>
          <button class="gp-tab" data-gp-tab="rooms"><i class="fa-solid fa-door-open"></i> ${this.t('panel.rooms')}</button>
          <button class="gp-tab" data-gp-tab="friends"><i class="fa-solid fa-user-plus"></i> ${this.t('panel.friends')}</button>
        </div>
        <div class="gp-body" id="gp-body"></div>
      </aside>`;
    document.body.appendChild(el);
    this.el = el;
    this.body = el.querySelector('#gp-body');
    el.addEventListener('click', (e) => {
      if (e.target.closest('[data-gp-close]')) return this.close();
      const tab = e.target.closest('[data-gp-tab]');
      if (tab) { this.tab = tab.dataset.gpTab; this.render(); }
      const join = e.target.closest('[data-gp-join]');
      if (join) {
        this.close();
        this.app.lobby.joinRoom(join.dataset.gpJoin);
        if (!window.location.hash.startsWith('#lobby')) this.app.router.navigate('#lobby');
      }
      if (e.target.closest('#gp-create-invite')) this.createInvite();
      if (e.target.closest('#gp-copy-code')) {
        const code = this.el.querySelector('#gp-invite-code')?.textContent;
        if (code) { navigator.clipboard.writeText(code); this.app.ui.showToast('success', this.t('lobby.inviteCopied')); }
      }
      if (e.target.closest('#gp-accept')) {
        const input = this.el.querySelector('#gp-invite-input');
        const code = (input?.value || '').trim().toUpperCase();
        if (code) {
          this.app.ws.sendAcceptInvite(code);
          this.app.ui.showToast('info', this.t('panel.joining'));
          this.close();
          if (!window.location.hash.startsWith('#lobby')) this.app.router.navigate('#lobby');
        }
      }
    });
    document.addEventListener('keydown', this._onKey);
  }

  open(tab) {
    this.ensure();
    if (tab) this.tab = tab;
    this.el.hidden = false;
    this.isOpen = true;
    this.render();
    if (this.tab === 'rooms') { try { this.app.ws.sendJoinLobby(); } catch (e) { /* socket not ready */ } }
    clearInterval(this._poll);
    this._poll = setInterval(() => { if (this.isOpen && this.tab === 'rooms') this.render(); }, 4000);
    this.app.sound?.playSafe('modal-open');
  }

  close() {
    if (!this.el) return;
    this.el.hidden = true;
    this.isOpen = false;
    clearInterval(this._poll);
  }

  // the duel calls this after every applied update so the Log tab stays live
  refreshLog() {
    if (this.isOpen && this.tab === 'log') this.render();
  }

  render() {
    if (!this.el) return;
    this.el.querySelectorAll('.gp-tab').forEach((b) => b.classList.toggle('on', b.dataset.gpTab === this.tab));
    if (this.tab === 'log') this.renderLog();
    else if (this.tab === 'rooms') this.renderRooms();
    else this.renderFriends();
  }

  renderLog() {
    const entries = this.app.duel?.logEntries || [];
    const inDuel = !!this.app.duel?.duelState && !document.getElementById('duel-root')?.hidden;
    this.body.innerHTML = entries.length ? entries.slice().reverse().map((e) =>
      `<div class="gp-log-row"><i class="fa-solid ${e.icon}"></i><span><b>${e.player}</b> ${e.text}</span></div>`).join('')
      : `<div class="gp-empty"><i class="fa-solid fa-scroll"></i><p>${this.t('panel.noLog')}</p></div>`;
  }

  renderRooms() {
    const rooms = this.app.lobby?.rooms || [];
    const rows = rooms.length ? rooms.map((r) => `
      <div class="gp-room">
        <div class="gp-room-main">
          <b>${this.esc(r.hostName)}</b>
          <span>${r.players}/${r.maxPlayers} ${r.hasPassword ? '<i class="fa-solid fa-lock" aria-hidden="true"></i>' : ''}${r.isRanked ? ' · ' + this.t('lobby.ranked') : ''}</span>
        </div>
        <button class="btn btn-primary btn-sm" data-gp-join="${r.roomId}" ${r.players >= r.maxPlayers ? 'disabled' : ''}>${r.players >= r.maxPlayers ? this.t('lobby.full') : this.t('lobby.join')}</button>
      </div>`).join('') : `<div class="gp-empty"><i class="fa-solid fa-door-closed"></i><p>${this.t('panel.noRooms')}</p></div>`;
    this.body.innerHTML = `
      <div class="gp-hint">${this.t('panel.roomsHint')}</div>
      <div class="gp-room-list">${rows}</div>`;
  }

  async renderFriends() {
    this.body.innerHTML = `
      <div class="gp-hint">${this.t('panel.friendsHint')}</div>
      <div class="gp-friend-actions">
        <button class="btn btn-primary" id="gp-create-invite"><i class="fa-solid fa-user-plus"></i> ${this.t('panel.createInvite')}</button>
        <div class="gp-invite-result" id="gp-invite-result" hidden>
          <span class="gp-invite-code" id="gp-invite-code"></span>
          <button class="btn btn-ghost btn-sm" id="gp-copy-code"><i class="fa-solid fa-copy"></i> ${this.t('common.copy')}</button>
        </div>
      </div>
      <div class="gp-accept">
        <input id="gp-invite-input" class="form-input" placeholder="${this.t('panel.joinCodePh')}" maxlength="12" autocomplete="off">
        <button class="btn btn-secondary" id="gp-accept"><i class="fa-solid fa-right-to-bracket"></i> ${this.t('panel.joinCode')}</button>
      </div>`;
    try {
      const res = await this.app.api.getInvites();
      const list = (res.invites || []).filter((i) => i.is_active !== 0).slice(0, 6);
      if (list.length) {
        this.body.insertAdjacentHTML('beforeend', `<div class="gp-invites"><h4>${this.t('panel.yourInvites')}</h4>${list.map((i) =>
          `<div class="gp-invite-row"><code>${this.esc(i.code)}</code><span>${i.uses}/${i.max_uses}</span></div>`).join('')}</div>`);
      }
    } catch (e) { /* not logged in / offline: fine */ }
  }

  async createInvite() {
    try {
      const result = await this.app.api.createInvite(1, 24);
      if (result.success) {
        const box = this.el.querySelector('#gp-invite-result');
        this.el.querySelector('#gp-invite-code').textContent = result.invite_code;
        box.hidden = false;
        navigator.clipboard.writeText(result.invite_url || result.invite_code).catch(() => {});
        this.app.ui.showToast('success', this.t('lobby.inviteCopied'));
        this.renderFriends();
      }
    } catch (e) {
      this.app.ui.showToast('error', e.message || this.t('panel.inviteFailed'));
    }
  }

  esc(text) {
    const d = document.createElement('div');
    d.textContent = text ?? '';
    return d.innerHTML.replace(/"/g, '&quot;');
  }
}

window.GlobalPanel = GlobalPanel;
// ============================================
   // Auth - Authentication UI & Logic
   // ============================================

console.log('auth.js module executing...');

class Auth {
  constructor(app) {
    this.app = app;
    this.loginForm = null;
    this.registerForm = null;
  }
  
  async init() {
    // Show the remembered user immediately, then verify the server session (cookies) for real.
    this.app.state.loadPersistedSession();
    const verify = async () => this.app.api.me();
    try {
      let result;
      try {
        result = await verify();
      } catch (e) {
        // access token expired -> silently refresh once and retry
        if (e.status === 401 && (await this.app.api.tryRefresh())) result = await verify();
        else throw e;
      }
      if (result?.success) {
        this.app.state.setUser(result.user);
        return true;
      }
    } catch (e) {
      console.log('No valid session');
    }
    this.app.state.clear();
    return false;
  }

  showLogin() {
    this.renderAuthPage();
    this.setupLoginForm();
  }
  
  // Kept for old links (#register): the app has ONE form that signs in or creates the account.
  showRegister() {
    this.showLogin();
  }
  
  renderAuthPage() {
    const t = (k, prm) => this.app.i18n.t(k, prm);
    const mainContent = document.getElementById('main-content');
    document.body.classList.add('auth-mode');

    mainContent.innerHTML = `
      <div class="auth-page">
        <div class="auth-shell">
          <div class="auth-brand" aria-hidden="true">
            <div class="auth-brand-emblem"><i class="fa-solid fa-crown"></i></div>
            <p class="auth-brand-title">Duel&nbsp;Master</p>
            <p class="auth-brand-sub">${t('auth.brandSub')}</p>
          </div>
          <div class="auth-card">
            <div class="auth-header">
              <h1 class="auth-title">${t('auth.welcomeBack')}</h1>
              <p class="auth-subtitle">${t('auth.signInSubtitle')}</p>
            </div>

            <form id="auth-form" class="auth-form" novalidate>
              <div class="form-group">
                <label for="username" class="form-label">${t('auth.username')}</label>
                <div class="input-icon-wrap">
                  <i class="fa-solid fa-user input-icon" aria-hidden="true"></i>
                  <input type="text" id="username" name="username" class="form-input" required minlength="3" maxlength="20"
                    placeholder="${t('auth.chooseUsernamePh')}" autocomplete="username" autocapitalize="none" spellcheck="false" autofocus>
                </div>
                <p class="form-help">${t('auth.errUsername')}</p>
              </div>
              <div class="form-group">
                <label for="password" class="form-label">${t('auth.password')}</label>
                <div class="input-icon-wrap">
                  <i class="fa-solid fa-lock input-icon" aria-hidden="true"></i>
                  <input type="password" id="password" name="password" class="form-input" required minlength="8" maxlength="72"
                    placeholder="${t('auth.passwordPh')}" autocomplete="current-password">
                  <button type="button" class="input-reveal" id="toggle-password" aria-label="${t('auth.showPassword')}" aria-pressed="false">
                    <i class="fa-solid fa-eye" aria-hidden="true"></i>
                  </button>
                </div>
                <p class="form-help">${t('auth.passwordHelp')}</p>
              </div>

              <div class="auth-auto-note">
                <i class="fa-solid fa-wand-magic-sparkles" aria-hidden="true"></i>
                <span>${t('auth.autoCreateHint')}</span>
              </div>

              <button type="submit" class="btn btn-primary btn-block btn-lg" id="auth-submit">
                <span class="btn-text">${t('auth.signIn')}</span>
                <span class="btn-loading" style="display: none;">
                  <span class="spinner"></span>
                  <span>${t('auth.signingIn')}</span>
                </span>
              </button>
            </form>

            <div class="auth-divider">
              <span>${t('auth.orGuest')}</span>
            </div>

            <button type="button" id="guest-btn" class="btn btn-outline btn-block">
              <i class="fa-solid fa-ghost" aria-hidden="true"></i>
              ${t('auth.playAsGuest')}
            </button>
          </div>
        </div>
      </div>
    `;

    document.getElementById('guest-btn').addEventListener('click', () => this.playAsGuest());
    const pw = document.getElementById('password');
    const toggle = document.getElementById('toggle-password');
    toggle?.addEventListener('click', () => {
      const show = pw.type === 'password';
      pw.type = show ? 'text' : 'password';
      toggle.setAttribute('aria-pressed', String(show));
      toggle.querySelector('i').className = show ? 'fa-solid fa-eye-slash' : 'fa-solid fa-eye';
    });
  }
  
  setupLoginForm() {
    const form = document.getElementById('auth-form');
    const submitBtn = form.querySelector('button[type="submit"]');
    const btnText = submitBtn.querySelector('.btn-text');
    const btnLoading = submitBtn.querySelector('.btn-loading');
    
    form.addEventListener('submit', async (e) => {
      e.preventDefault();
      
      const formData = new FormData(form);
      const username = formData.get('username');
      const password = formData.get('password');
      const remember = true;
      
      // Validate before hitting the server
      const name = String(username || '').trim();
      if (!name || !password) {
        this.app.ui.showToast('error', this.app.i18n.t('auth.errFillAll'));
        return;
      }
      if (!/^[a-zA-Z0-9_]+$/.test(name) || name.length < 3 || name.length > 20) {
        this.app.ui.showToast('error', this.app.i18n.t('auth.errUsername'));
        return;
      }
      if (password.length < 8) {
        this.app.ui.showToast('error', this.app.i18n.t('auth.errPasswordShort'));
        return;
      }
      
      // Show loading
      submitBtn.disabled = true;
      btnText.style.display = 'none';
      btnLoading.style.display = 'inline-flex';
      
      try {
        const result = await this.app.api.login(name, password);
        
        if (result.success) {
          this.app.state.setUser(result.user, { remember });
          document.body.classList.remove('auth-mode');
          const key = result.created ? 'auth.welcomeNewUser' : 'auth.welcomeBackUser';
          this.app.ui.showToast('success', this.app.i18n.t(key, { name: result.user.username }));
          
          // Trigger login flow
          await this.app.onLogin();
        }
      } catch (error) {
        const msg = /invalid credentials/i.test(error.message || '')
          ? this.app.i18n.t('auth.errWrongPassword')
          : (error.message || 'Login failed');
        this.app.ui.showToast('error', msg);
      } finally {
        submitBtn.disabled = false;
        btnText.style.display = 'inline';
        btnLoading.style.display = 'none';
      }
    });
  }
  
  setupRegisterForm() {
    const form = document.getElementById('auth-form');
    const submitBtn = form.querySelector('button[type="submit"]');
    const btnText = submitBtn.querySelector('.btn-text');
    const btnLoading = submitBtn.querySelector('.btn-loading');
    
    form.addEventListener('submit', async (e) => {
      e.preventDefault();
      
      const formData = new FormData(form);
      const username = formData.get('username');
      const password = formData.get('password');
      
      // Validate
      if (!username || !password) {
        this.app.ui.showToast('error', this.app.i18n.t('auth.errFillAll'));
        return;
      }
      
      if (password.length < 8) {
        this.app.ui.showToast('error', this.app.i18n.t('auth.errPasswordShort'));
        return;
      }
      
      if (!/^[a-zA-Z0-9_]+$/.test(username)) {
        this.app.ui.showToast('error', this.app.i18n.t('auth.errUsername'));
        return;
      }
      
      // Show loading
      submitBtn.disabled = true;
      btnText.style.display = 'none';
      btnLoading.style.display = 'inline-flex';
      
      try {
        const result = await this.app.api.register(username, '', password);
        
        if (result.success) {
          this.app.state.setUser(result.user, { remember: true });
          
          this.app.ui.showToast('success', this.app.i18n.t('auth.welcomeNewUser', { name: result.user.username }));
          
          // Trigger login flow
          await this.app.onLogin();
        }
      } catch (error) {
        this.app.ui.showToast('error', error.message || 'Registration failed');
      } finally {
        submitBtn.disabled = false;
        btnText.style.display = 'inline';
        btnLoading.style.display = 'none';
      }
    });
  }
  
  async playAsGuest() {
    try {
      // Server creates the guest with a random, unknown password (the old client registered
      // every guest with the same hard-coded password).
      const result = await this.app.api.guest();
      if (result.success) {
        this.app.state.setUser({ ...result.user, isGuest: true }, { remember: false });
        this.app.ui.showToast('info', this.app.i18n.t('auth.guestInfo'));
        await this.app.onLogin();
      }
    } catch (error) {
      this.app.ui.showToast('error', error.message || 'Failed to create guest account');
    }
  }
  
  async logout() {
    try {
      await this.app.api.logout();
    } catch (e) {
      // Ignore logout errors
    }
    
    this.app.onLogout();
    this.app.ui.showToast('success', this.app.i18n.t('auth.loggedOut'));
  }
}

// Expose to window
window.Auth = Auth;
// ============================================
// Learn — interactive tutorial ("learn trial")
// 8 illustrated lessons + quiz checks + a guided
// practice duel vs the AI with on-screen coaching.
// ============================================

console.log('learn.js module executing...');

class Learn {
  constructor(app) {
    this.app = app;
    this.step = 0;
    this.quizAnswered = new Set();
  }

  static get LESSONS() {
    return [
      { id: 'l1', icon: 'fa-heart-pulse', art: 'lp' },
      { id: 'l2', icon: 'fa-circle-nodes', art: 'phases' },
      { id: 'l3', icon: 'fa-wand-sparkles', art: 'summon' },
      { id: 'l4', icon: 'fa-khanda', art: 'battle' },
      { id: 'l5', icon: 'fa-scroll', art: 'spells' },
      { id: 'l6', icon: 'fa-link', art: 'extra' },
      { id: 'l7', icon: 'fa-bolt', art: 'scripted' },
      { id: 'l8', icon: 'fa-chess-knight', art: 'strategy' },
    ];
  }

  static get QUIZZES() { return ['quiz1', 'quiz2', 'quiz3']; }

  async show() {
    this.step = Math.min(Number(localStorage.getItem('dm_learn_step') || 0), Learn.LESSONS.length);
    const mainContent = document.getElementById('main-content');
    mainContent.innerHTML = this.getHTML();
    this.bind();
    this.renderStep();
  }

  getHTML() {
    const t = (k, p) => this.app.i18n.t(k, p);
    return `
      <div class="learn-page">
        <div class="page-header">
          <h1 class="page-title"><i class="fa-solid fa-graduation-cap" aria-hidden="true"></i> ${t('learn.title')}</h1>
          <p class="page-subtitle">${t('learn.subtitle')}</p>
        </div>

        <div class="learn-progress-bar" role="progressbar" aria-valuemin="0" aria-valuemax="${Learn.LESSONS.length}" aria-valuenow="0">
          <div class="learn-progress-fill" id="learn-progress-fill" style="width:0%"></div>
        </div>

        <div class="learn-stage" id="learn-stage"><!-- lesson card injected here --></div>

        <div class="learn-nav" id="learn-nav"><!-- buttons injected here --></div>

        <div class="learn-practice-card">
          <div class="learn-practice-icon"><i class="fa-solid fa-robot" aria-hidden="true"></i></div>
          <div class="learn-practice-body">
            <h3>${t('learn.practiceDuel')}</h3>
            <p>${t('learn.practiceHint')}</p>
          </div>
          <button class="btn btn-primary" id="learn-practice-btn">
            <i class="fa-solid fa-play" aria-hidden="true"></i> ${t('lobby.startDuel')}
          </button>
        </div>
      </div>
    `;
  }

  bind() {
    document.getElementById('learn-practice-btn')?.addEventListener('click', () => this.startPracticeDuel());
  }

  totalSteps() { return Learn.LESSONS.length; }

  saveProgress() {
    localStorage.setItem('dm_learn_step', String(this.step));
  }

  renderStep() {
    const t = (k, p) => this.app.i18n.t(k, p);
    const stage = document.getElementById('learn-stage');
    const nav = document.getElementById('learn-nav');
    const fill = document.getElementById('learn-progress-fill');
    if (!stage || !nav) return;
    const n = this.step;
    const total = this.totalSteps();
    fill.style.width = `${Math.round((n / total) * 100)}%`;
    fill.parentElement.setAttribute('aria-valuenow', String(n));

    // finished -> celebration card
    if (n >= total) {
      stage.innerHTML = `
        <div class="learn-card learn-done">
          <div class="learn-art art-done"><i class="fa-solid fa-trophy" aria-hidden="true"></i></div>
          <h2 class="learn-card-title">${t('learn.doneTitle')}</h2>
          <p class="learn-card-body">${t('learn.doneMsg')}</p>
        </div>`;
      nav.innerHTML = `
        <button class="btn btn-secondary" id="learn-restart"><i class="fa-solid fa-rotate-left"></i> ${t('learn.restart')}</button>
        <button class="btn btn-primary" id="learn-to-practice"><i class="fa-solid fa-robot"></i> ${t('learn.practiceDuel')}</button>`;
      document.getElementById('learn-restart').onclick = () => { this.step = 0; this.quizAnswered.clear(); this.saveProgress(); this.renderStep(); };
      document.getElementById('learn-to-practice').onclick = () => this.startPracticeDuel();
      return;
    }

    const lesson = Learn.LESSONS[n];
    const quizKey = `learn.${lesson.id}`; // lessons l2, l4, l6 have a quiz after them? -> simpler: quizzes keyed by index
    const quiz = this.quizForStep(n);

    stage.innerHTML = `
      <div class="learn-card">
        <div class="learn-art art-${lesson.art}"><i class="fa-solid ${lesson.icon}" aria-hidden="true"></i></div>
        <div class="learn-progress-label">${t('learn.progress', { n: n + 1, total })}</div>
        <h2 class="learn-card-title">${t(`learn.${lesson.id}.title`)}</h2>
        <p class="learn-card-body">${t(`learn.${lesson.id}.body`)}</p>
        ${quiz ? this.renderQuiz(quiz) : ''}
      </div>`;

    nav.innerHTML = `
      ${n > 0 ? `<button class="btn btn-secondary" id="learn-prev"><i class="fa-solid fa-arrow-left"></i> ${t('common.previous')}</button>` : ''}
      <button class="btn btn-primary" id="learn-next">${n + 1 >= total ? t('learn.finish') : t('common.next')} <i class="fa-solid fa-arrow-right"></i></button>`;

    document.getElementById('learn-next').onclick = () => { this.step++; this.saveProgress(); this.renderStep(); };
    document.getElementById('learn-prev')?.addEventListener('click', () => { this.step--; this.saveProgress(); this.renderStep(); });

    if (quiz) {
      stage.querySelectorAll('.learn-quiz-option').forEach((opt) => {
        opt.addEventListener('click', () => {
          const q = stage.querySelector('.learn-quiz');
          const correct = opt.dataset.correct === '1';
          q.classList.add(correct ? 'quiz-correct' : 'quiz-wrong');
          if (correct) {
            opt.classList.add('correct');
            this.app.ui.showToast('success', t('learn.correct'));
            this.quizAnswered.add(quiz.key);
          } else {
            opt.classList.add('wrong');
            this.app.ui.showToast('warning', t('learn.wrong'));
          }
        });
      });
    }
  }

  quizForStep(n) {
    // one quiz after lessons 2, 4 and 6 (indexes 1, 3, 5)
    const map = { 1: 'quiz1', 3: 'quiz2', 5: 'quiz3' };
    const key = map[n];
    if (!key) return null;
    return { key, q: `learn.${key}.q`, a1: `learn.${key}.a1`, a2: `learn.${key}.a2`, a3: `learn.${key}.a3` };
  }

  renderQuiz(quiz) {
    const t = (k) => this.app.i18n.t(k);
    const shuffled = [
      { k: quiz.a1, c: '0' }, { k: quiz.a2, c: '1' }, { k: quiz.a3, c: '0' },
    ].sort(() => Math.random() - 0.5);
    return `
      <div class="learn-quiz ${this.quizAnswered.has(quiz.key) ? 'quiz-correct' : ''}">
        <div class="learn-quiz-title"><i class="fa-solid fa-circle-question" aria-hidden="true"></i> ${t('learn.quizTitle')}</div>
        <p class="learn-quiz-q">${t(quiz.q)}</p>
        <div class="learn-quiz-options">
          ${shuffled.map((a) => `<button class="learn-quiz-option" data-correct="${a.c}">${t(a.k)}</button>`).join('')}
        </div>
      </div>`;
  }

  // ---- Practice duel ------------------------------------------------------

  async startPracticeDuel() {
    try {
      const result = await this.app.api.getDecks();
      const decks = result?.decks || [];
      if (!decks.length) {
        this.app.ui.showToast('warning', this.app.i18n.t('deck.noDecks'));
        this.app.router.navigate('#deck');
        return;
      }
      // prefer a valid deck, fall back to the first one
      const deck = decks.find((d) => (d.main_count || 0) >= 40) || decks[0];
      this.app.learnPractice = true; // duel.js shows coaching hints while set
      this.app.ui.showToast('info', this.app.i18n.t('learn.practiceStarted'));
      this.app.ws.sendStartAIDuel(deck.id, 0); // easy AI for the trial
    } catch (e) {
      console.error('Practice duel error:', e);
      this.app.ui.showToast('error', e.message || this.app.i18n.t('toast.pageFailed'));
    }
  }

  // ---- Coaching overlay (duel.js calls this on every state update) --------

  static get HINTS() {
    return [
      { phase: 1, icon: 'fa-arrow-down-1-9', key: 'duel.phaseDraw', hint: 'learn.l2.body' },
      { phase: 3, icon: 'fa-wand-sparkles', key: 'duel.phaseMain1', hint: 'learn.l3.body' },
      { phase: 4, icon: 'fa-khanda', key: 'duel.phaseBattle', hint: 'learn.l4.body' },
    ];
  }

  showPracticeHint(state) {
    if (!this.app.learnPractice) return;
    const t = (k) => this.app.i18n.t(k);
    const phase = state?.currentPhase;
    const tip = Learn.HINTS.find((h) => h.phase === phase);
    let bar = document.getElementById('practice-hint-bar');
    if (!tip) { bar?.remove(); return; }
    if (!bar) {
      bar = document.createElement('div');
      bar.id = 'practice-hint-bar';
      bar.className = 'practice-hint-bar';
      const badge = document.createElement('span');
      badge.className = 'practice-badge';
      badge.textContent = t('duel.practiceBadge');
      bar.prepend(badge);
      document.getElementById('duel-root')?.appendChild(bar);
    }
    bar.innerHTML = `
      <span class="practice-badge">${t('duel.practiceBadge')}</span>
      <i class="fa-solid ${tip.icon}" aria-hidden="true"></i>
      <span><strong>${t(tip.key)}:</strong> ${t(tip.hint)}</span>
      <button class="practice-hint-close" aria-label="${t('common.close')}"><i class="fa-solid fa-xmark" aria-hidden="true"></i></button>`;
    bar.querySelector('.practice-hint-close')?.addEventListener('click', () => bar.remove());
  }

  stopPractice() {
    this.app.learnPractice = false;
    document.getElementById('practice-hint-bar')?.remove();
  }

  escapeHtml(text) {
    if (!text) return '';
    const div = document.createElement('div');
    div.textContent = text;
    return div.innerHTML;
  }
}

window.Learn = Learn;

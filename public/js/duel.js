// ============================================
// Duel screen — MERGED build (v10)
//  * UI/UX base: responsive arena, focus mode, fullscreen, i18n, resume,
//    prompts, chain panel, piles, replay  (from DuelMaster v5/v6)
//  * Animation/VFX layer: update queue, card flights, attack lunges with
//    beams, destruction explosions, banish vortex, activation cut-ins,
//    three.js particles, screen shake, LP float numbers, action feed,
//    turn banners, low-LP heartbeat vignette  (from the "fixed" round 4)
//  * v10 layout — EVERY pixel works: nothing floats over the board and
//    nothing sits empty. Top strip = turn + phases + opponent hand peek;
//    side gutters carry the player bars AND the deck/graveyard/extra
//    piles (the old empty margins hold real game content now); bottom
//    strip = status | MY HAND (bigger cards, --hw) | phase buttons.
//  * Click any card -> card information; drag hand cards onto a zone.
// ============================================

const A = { SUMMON: 0, SET: 1, ACTIVATE: 2, ATTACK: 3, CHANGE_POSITION: 4, END_PHASE: 5, SURRENDER: 6, FLIP_SUMMON: 9 };
const PHASE = { DRAW: 0, STANDBY: 1, MAIN_1: 2, BATTLE: 3, MAIN_2: 4, END: 5 };
const PHASE_CHIPS = [
  { id: PHASE.MAIN_1, key: 'duel.phaseMain1', icon: 'fa-hand' },
  { id: PHASE.BATTLE, key: 'duel.phaseBattle', icon: 'fa-khanda' },
  { id: PHASE.MAIN_2, key: 'duel.phaseMain2', icon: 'fa-hand' },
  { id: PHASE.END, key: 'duel.phaseEnd', icon: 'fa-flag-checkered' },
];
// Board layout constants (single source of truth: JS publishes them as CSS variables)
const LAYOUT = {
  oppHand: 0.2,      // opponent hand peeks from the top edge: fraction of a card height
  hand: 0.66,        // my hand peeks from the bottom edge: fraction of a card height (see the card art, not a sliver)
  handK: 1.45,       // hand cards are BIGGER than field cards (they are the ones you read)
  pileK: 1.18,       // gutter pile cards, as a fraction of a field card (must match .dl-side CSS)
  strip1: 44,        // px: top strip height (turn + phases + opponent hand peek)
  strip1Small: 32,   // px: same, on small screens
  minGutter: 236,    // px: narrowest side gutter that still fits bar / phases / buttons
  minGutterSmall: 208, // same, on small screens (< 900px wide)
  gutterGap: 10,     // px between the gutters and the board
  narrow: 900,       // px: below this the stacked layout puts phases and buttons on two rows
  fab: 58,           // px: top-right corner owned by the focus-mode menu button
  maxCw: 360,        // px: card cap so 4K screens actually use their pixels
  minCw: { side: 28, tiny: 40, phone: 48, tablet: 64 },
};
const CARD_BACK = '/assets/cards/back.png?v=2';
const PROMPT = { CHAIN: 1, SELECT_CARD: 2, SELECT_EFFECT: 3, SELECT_POSITION: 4, YES_NO: 5 };
const MAX_LP_BAR = 8000;

class Duel {
  constructor(app) {
    this.app = app;
    this.duelId = null;
    this.duelState = null;
    this.prevState = null;
    this.isReplay = false;
    this.mode = null; // null | 'tribute' | 'attack' | 'place'
    this.pending = null;
    this.pinned = null;
    this.seen = new Set();
    this.replay = null;
    // animation queue state
    this.queue = [];
    this.pumping = false;
    this.lastTurnPlayer = undefined;
    // preferences (duel settings panel)
    this.prefs = { fx: window.DM_LITE ? 'off' : 'high', speed: 'normal', sfx: true, hints: true };
    this.loadPrefs();
    this.fx = (window.THREE && window.DuelFX && this.prefs.fx !== 'off') ? new DuelFX() : DuelFX.none();
    this._resize = () => this.fitBoard();
  }

  // ------------------------------------------------------------------
  // Preferences
  // ------------------------------------------------------------------

  loadPrefs() {
    try { Object.assign(this.prefs, JSON.parse(localStorage.getItem('dm_duel_prefs') || '{}')); } catch (e) { /* ignore */ }
    if (this.prefs.speed === undefined) this.prefs.speed = 'normal';
    if (this.prefs.fx === undefined) this.prefs.fx = 'high';
  }
  savePrefs() { try { localStorage.setItem('dm_duel_prefs', JSON.stringify(this.prefs)); } catch (e) { /* ignore */ } }

  // ------------------------------------------------------------------
  // Page lifecycle
  // ------------------------------------------------------------------

  async show(duelId) {
    this.duelId = duelId;
    this.isReplay = false;
    this.mode = null;
    this.pending = null;
    this.seen = new Set();
    this.prevState = null;
    this.lastTurnPlayer = undefined;

    // remember the live duel so shop/lobby can offer "return to duel" (and page
    // reloads can re-sync from the server, which keeps duels in memory)
    try { sessionStorage.setItem('dm_live_duel', String(duelId || '')); } catch (e) { /* ignore */ }

    // The 3D page background isn't used on this screen (the duel has its own FX layer)
    const three = document.getElementById('three-canvas-container');
    if (three) three.style.display = 'none';

    document.getElementById('main-content').innerHTML = this.template();
    document.body.classList.add('in-duel');
    this.promptId = null;
    this.loadScriptInfo();
    this.initFX();
    this.bind();
    this.bindFullscreen();
    window.addEventListener('resize', this._resize);
    window.addEventListener('orientationchange', this._resize);
    window.visualViewport?.addEventListener('resize', this._resize);
    this.fitBoard();
    if (this.duelState) this.render();
    else if (duelId) {
      // page reloaded mid-duel: the server still has the duel. Ask it to push the
      // current state by sending an intentionally invalid (harmless) action — the
      // server replies with a full duelUpdate for unknown actions.
      this.setBanner(this.t('duel.waitingData'));
      this.syncFromServer(duelId);
    } else this.setBanner(this.t('duel.waitingData'));
    this.app.ui.updateDuelFocus?.();
  }

  // Force the server to send the current duel state (safe: unknown actions never mutate).
  syncFromServer(duelId) {
    if (this._syncTried === duelId) return;
    this._syncTried = duelId;
    try { this.send({ type: 999 }); } catch (e) { /* socket not open yet: queued */ }
    clearTimeout(this._syncTimer);
    this._syncTimer = setTimeout(() => {
      if (!this.duelState && document.getElementById('duel-root')) {
        // no duel with this id on the server (restart / finished): go back to the lobby
        this.app.ui.showToast('warning', this.t('duel.gone'));
        this.clearLiveDuel();
        this.app.router.navigate('#lobby');
      }
    }, 5000);
  }

  clearLiveDuel() {
    this.duelId = null;
    this.duelState = null;
    try { sessionStorage.removeItem('dm_live_duel'); } catch (e) { /* ignore */ }
    this.app.ui.updateDuelFocus?.();
  }

  hide() {
    clearInterval(this._promptTimer);
    clearInterval(this._lowTimer);
    clearTimeout(this._syncTimer);
    this.disarmFsOnGesture();
    if (this._fsChange) {
      document.removeEventListener('fullscreenchange', this._fsChange);
      document.removeEventListener('webkitfullscreenchange', this._fsChange);
      this._fsChange = null;
    }
    // leaving the duel also leaves fullscreen so the header/bottom bars return
    this.exitFs();
    document.body.classList.remove('in-duel');
    this.disposeFX();
    this.closeModal();
    this.closeMenu();
    this.closeSettings();
    window.removeEventListener('resize', this._resize);
    window.removeEventListener('orientationchange', this._resize);
    window.visualViewport?.removeEventListener('resize', this._resize);
  }

  // Phones in portrait are width-bound (7 columns must fit). Landscape roughly
  // doubles the card size, so suggest it once per session.
  maybeRotateHint() {
    try {
      if (sessionStorage.getItem('dm_rotate_hint')) return;
      if (window.innerWidth < 640 && window.innerHeight > window.innerWidth) {
        sessionStorage.setItem('dm_rotate_hint', '1');
        setTimeout(() => this.app.ui.showToast('info', this.t('duel.rotateHint'), '', 6000), 1200);
      }
    } catch (e) { /* ignore */ }
  }

  template() {
    const pile = (side, kind, icon, label) => `
      <button class="dl-pile dl-pile-${kind}" data-pile="${kind}" data-side="${side}" type="button" title="${label}">
        <span class="dl-pile-card"><img src="${CARD_BACK}" alt=""><b class="dl-pile-count" data-count>0</b></span>
        <span class="dl-pile-label"><i class="fa-solid ${icon}"></i> ${label}</span>
      </button>`;
    const zones = (side, row, n) => Array.from({ length: n }, (_, i) =>
      `<div class="dl-zone" data-side="${side}" data-row="${row}" data-index="${i}"><i class="fa-solid ${row === 'mon' ? 'fa-khanda' : 'fa-wand-sparkles'} dl-zone-ghost"></i></div>`).join('');
    const fieldZone = (side) => `<div class="dl-zone dl-zone-field" data-side="${side}" data-row="field" data-index="0" title="${this.t('duel.fieldSpell')}"><i class="fa-solid fa-mountain-sun dl-zone-ghost"></i></div>`;
    const bar = (side) => `
      <div class="dl-bar dl-bar-${side}" id="bar-${side}">
        <img class="dl-avatar" data-avatar src="/assets/avatars/default.png?v=2" alt="">
        <div class="dl-bar-main">
          <div class="dl-bar-top"><span class="dl-name" data-name></span><span class="dl-turn-dot" data-turn></span></div>
          <div class="dl-lp"><div class="dl-lp-fill" data-lpfill></div><span class="dl-lp-text" data-lp>8000</span></div>
        </div>
        <div class="dl-chips">
          <span class="dl-chip" title="${this.t('duel.cardsInHand')}"><i class="fa-solid fa-hand"></i> <b data-hand>0</b></span>
          <span class="dl-chip" title="${this.t('duel.cardsInDeck')}"><i class="fa-solid fa-layer-group"></i> <b data-deck>0</b></span>
          <button class="dl-chip dl-chip-btn" data-pile="banished" data-side="${side}" title="${this.t('duel.banished')}"><i class="fa-solid fa-ban"></i> <b data-banished>0</b></button>
        </div>
      </div>`;


    // v10: NOTHING floats over the board and NOTHING is left empty. The board is
    // one grid: a top strip (turn + phases + opponent hand peek), the two fields
    // in the centre, two SIDE GUTTERS that carry the player bars and the
    // deck/graveyard/extra piles (real content where the old empty margins were),
    // and a bottom strip (status | MY HAND | phase buttons). On phones everything
    // stacks vertically instead (see "v10 LAYOUT" in duel.css).
    return `
    <div class="dl" id="duel-root">
      <section class="dl-board dl-v2" id="dl-board">
        <div class="dl-opp-hand" id="opp-hand"></div>
        <div class="dl-hud dl-hud-opp">${bar('opp')}<div class="dl-slots">${fieldZone('opp')}${pile('opp', 'extra', 'fa-gem', this.t('duel.extraZone'))}${pile('opp', 'gy', 'fa-skull', this.t('duel.graveyard'))}${pile('opp', 'deck', 'fa-layer-group', this.t('duel.deckZone'))}</div></div>
        <div class="dl-field dl-field-opp"><div class="dl-row dl-row-st">${zones('opp', 'st', 5)}</div><div class="dl-row dl-row-mon">${zones('opp', 'mon', 5)}</div><div class="dl-lrow"><div class="dl-emz"><div class="dl-zone dl-zone-emz" data-side="opp" data-row="emz" data-index="1"></div></div><div class="dl-emz"><div class="dl-zone dl-zone-emz" data-side="opp" data-row="emz" data-index="0"></div></div></div></div>
        <div class="dl-center"><div class="dl-orb"></div></div>
        <div class="dl-mid">
          <div class="dl-ph"><div class="dl-turn-label" id="dl-turn-label"></div></div>
          <div class="dl-mid-actions">
          <button class="dl-btn dl-btn-primary dl-act-next" id="btn-next" type="button"><i class="fa-solid fa-forward-step"></i> <span>${this.t('duel.skip')}</span></button>
          <button class="dl-btn dl-btn-ghost dl-act-ico" id="btn-log" type="button" title="${this.t('panel.title')}"><i class="fa-solid fa-scroll"></i></button>
          <button class="dl-btn dl-btn-ghost dl-act-ico" id="btn-settings" type="button" title="${this.t('duel.settings')}"><i class="fa-solid fa-gear"></i></button>
          <button class="dl-btn dl-btn-danger dl-act-ico" id="btn-surrender" type="button" title="${this.t('duel.surrender')}"><i class="fa-solid fa-flag"></i></button>
        </div>
          <div class="dl-status" id="dl-status">
          <div class="dl-hint" id="dl-hint" hidden></div>
          <div class="dl-wait" id="dl-wait" hidden></div>
          <div class="dl-chain" id="dl-chain" hidden></div>
          <div class="dl-feed" id="dl-feed"></div>
        </div>
        </div>
        <div class="dl-field dl-field-me"><div class="dl-lrow"><div class="dl-emz"><div class="dl-zone dl-zone-emz" data-side="me" data-row="emz" data-index="0"></div></div><div class="dl-emz"><div class="dl-zone dl-zone-emz" data-side="me" data-row="emz" data-index="1"></div></div></div><div class="dl-row dl-row-mon">${zones('me', 'mon', 5)}</div><div class="dl-row dl-row-st">${zones('me', 'st', 5)}</div></div>
        <div class="dl-hud dl-hud-me">${bar('me')}<div class="dl-slots">${fieldZone('me')}${pile('me', 'extra', 'fa-gem', this.t('duel.extraZone'))}${pile('me', 'gy', 'fa-skull', this.t('duel.graveyard'))}${pile('me', 'deck', 'fa-layer-group', this.t('duel.deckZone'))}</div></div>
        <div class="dl-hand" id="my-hand"></div>
      </section>

      <div class="dl-vignette" id="dl-vignette"></div>
      <div class="dl-ghosts" id="dl-ghosts"></div>
      <svg class="dl-arrow" id="dl-arrow" hidden><defs><marker id="dl-arrowhead" markerWidth="8" markerHeight="8" refX="4" refY="4" orient="auto"><path d="M0,0 L8,4 L0,8 z" fill="#ff7a3a"/></marker></defs><path id="dl-arrow-path" d="" stroke="#ff7a3a" stroke-width="5" stroke-linecap="round" fill="none" marker-end="url(#dl-arrowhead)"/></svg>
      <div class="dl-zoom" id="dl-zoom" hidden></div>
      <div class="dl-cutscene" id="dl-cutscene" hidden></div>
      <div class="dl-banner" id="dl-banner"></div>
      <div class="dl-menu" id="dl-menu" hidden></div>
      <div class="dl-settings" id="dl-settings" hidden></div>
      <div class="dl-modal" id="dl-modal" hidden></div>
      <div class="dl-prompt" id="dl-prompt" hidden></div>
    </div>`;
  }

  bind() {
    const root = document.getElementById('duel-root');
    root.addEventListener('click', (e) => this.onClick(e));
    root.addEventListener('mouseover', (e) => this.onHover(e));
    root.addEventListener('mouseout', () => this.hideZoom());
    root.addEventListener('contextmenu', (e) => {
      // right-click / long-press any card -> card information
      const el = e.target.closest('.dc[data-iid]');
      if (!el || el.closest('#dl-prompt')) return;
      e.preventDefault();
      const card = this.cardByIid(el.dataset.iid);
      if (card) this.showCardInfo(card);
    });
    // drag & drop from the hand
    document.removeEventListener('pointermove', this._move);
    document.removeEventListener('pointerup', this._up);
    this._move = (e) => this.onPointerMove(e);
    this._up = (e) => this.onPointerUp(e);
    document.addEventListener('pointermove', this._move);
    document.addEventListener('pointerup', this._up);
    root.addEventListener('pointerdown', (e) => this.onPointerDown(e));

    document.getElementById('btn-next').addEventListener('click', () => this.endTurn());
    document.getElementById('btn-surrender').addEventListener('click', () => this.confirmSurrender());
    document.getElementById('btn-log').addEventListener('click', () => this.app.globalPanel?.open('log'));
    document.getElementById('btn-settings').addEventListener('click', (e) => { e.stopPropagation(); this.toggleSettings(); });
    this._keys = (e) => this.onKey(e);
    document.addEventListener('keydown', this._keys);
  }

  // ------------------------------------------------------------------
  // Localization helpers
  // ------------------------------------------------------------------

  t(key, params) { return this.app.i18n.t(key, params); }

  // localized card name (card metadata i18n: 500-card pool fa/ar)
  ln(card) { return this.app.i18n.cardName(card) || card.name || ''; }

  // English name -> localized name map built from the live duel state,
  // used to translate server-side action-log sentences.
  nameMap() {
    if (this._nameMap && this._nameMapLang === this.app.i18n.lang) return this._nameMap;
    const map = {};
    const s = this.duelState;
    const add = (c) => { if (c && c.name && c.cardId) { const loc = window.CARDS_I18N?.[this.app.i18n.lang]?.[c.cardId]; if (loc?.name) map[c.name] = loc.name; } };
    if (s) for (const p of [s.player, s.opponent]) {
      for (const pool of [p.hand, p.graveyard, p.banished, p.extraCards, p.field.monsterZones, p.field.extraMonsterZones, p.field.spellTrapZones, [p.field.fieldZone]]) (pool || []).forEach(add);
    }
    this._nameMap = map;
    this._nameMapLang = this.app.i18n.lang;
    return map;
  }

  // Server log sentences are English templates with card names embedded;
  // rebuild them in the active language using pattern matching.
  localizeLogText(raw) {
    const text = String(raw || '');
    if (this.app.i18n.lang === 'en') return text;
    const key = this.app.i18n.lang + text;
    this._logText ||= new Map();
    if (!this._logText.has(key)) this._logText.set(key, this.translateLog(text));
    return this._logText.get(key);
  }

  translateLog(text) {
    const names = Object.keys(this.nameMap());
    const longestFirst = [...names].sort((a, b) => b.length - a.length);
    // replace card names with a placeholder token before pattern matching
    let work = text;
    const slots = [];
    for (const n of longestFirst) {
      const idx = work.indexOf(n);
      if (idx >= 0) { slots.push(n); work = work.replace(n, `\u0001${slots.length - 1}\u0001`); }
    }
    const R = (key, params) => this.t(key, params);
    const pos = (s) => /defense/i.test(s) ? R('duel.posWordDefense') : R('duel.posWordAttack');
    const patterns = [
      [/^Normal summoned \u00010\u0001 in attack position$/, () => R('log.normalSummon', { card: slots[0] })],
      [/^Special summoned \u00010\u0001 in (attack|defense) position$/, (m) => R('log.specialSummon', { card: slots[0], pos: pos(m[1]) })],
      [/^Flip summoned \u00010\u0001$/, () => R('log.flipSummon', { card: slots[0] })],
      [/^Xyz Summoned \u00010\u0001 with (\d+) materials$/, (m) => R('log.xyz', { card: slots[0], n: m[1] })],
      [/^Synchro Summoned \u00010\u0001 using (\d+) materials$/, (m) => R('log.synchro', { card: slots[0], n: m[1] })],
      [/^Fusion Summoned \u00010\u0001 using (\d+) materials$/, (m) => R('log.fusion', { card: slots[0], n: m[1] })],
      [/^Link Summoned \u00010\u0001 \(Link-(\d+)\)$/, (m) => R('log.link', { card: slots[0], n: m[1] })],
      [/^Ritual Summoned \u00010\u0001$/, () => R('log.ritual', { card: slots[0] })],
      [/^Pendulum Summoned (\d+) monster\(s\)$/, (m) => R('log.pendulum', { n: m[1] })],
      [/^Set \u00010\u0001 face-down$/, () => R('log.set', { card: slots[0] })],
      [/^Changed \u00010\u0001 to (attack|defense) position$/, (m) => R('log.position', { card: slots[0], pos: pos(m[1]) })],
      [/^\u00010\u0001 attacks \u00011\u0001$/, () => R('log.attack', { a: slots[0], b: slots[1] })],
      [/^\u00010\u0001 attacks directly$/, () => R('log.direct', { a: slots[0] })],
      [/^\u00010\u0001's attack was stopped$/, () => R('log.stopped', { a: slots[0] })],
      [/^Activated \u00010\u0001$/, () => R('log.activated', { card: slots[0] })],
      [/^Attack interrupted$/, () => R('log.attackInterrupted')],
      [/^Ended phase$/, () => R('log.endPhase')],
    ];
    for (const [re, fn] of patterns) {
      const m = work.match(re);
      if (m) return fn(m);
    }
    // unknown pattern: restore names and show as-is
    return work.replace(/\u0001(\d+)\u0001/g, (_, i) => slots[Number(i)] || '');
  }

  // ------------------------------------------------------------------
  // v10 BOARD FITTER — one fixed card size per screen, EVERY pixel used.
  //
  //  * --cw (field cards) and --hw (HAND cards — bigger, they are the ones
  //    you actually read) depend ONLY on the viewport, never on the game
  //    state: placing / removing a card can no longer resize anything.
  //  * Two layouts are tried and the one that gives bigger cards wins:
  //      - "side":  top strip (turn + phases + opp hand peek), the two
  //                 fields in the middle, and two SIDE GUTTERS that carry
  //                 the player bars + deck/graveyard/extra piles + status +
  //                 phase buttons — the old empty margins now hold real
  //                 game content. Bottom strip: status | hand | buttons.
  //      - "stack": bars, phases, buttons, status sit above/below the
  //                 field (phones in portrait, tablets in portrait).
  //  * Nothing floats over the board, so nothing can overlap.
  // ------------------------------------------------------------------

  // One layout for every screen: a single column when tall, player info beside
  // the field when wide. Whichever gives the bigger cards wins.
  fitBoard() {
    const board = document.getElementById('dl-board');
    if (!board) return;
    const root = document.getElementById('duel-root');
    if (root) root.style.height = `${Math.floor(window.visualViewport?.height || window.innerHeight)}px`;
    this.vvBound ||= (window.visualViewport?.addEventListener('resize', () => this.fitBoard()), true);
    const cs = getComputedStyle(board);
    const px = (v) => parseFloat(v) || 0;
    const W = Math.max(240, (board.clientWidth || window.innerWidth) - px(cs.paddingLeft) - px(cs.paddingRight));
    const H = Math.max(240, (board.clientHeight || window.visualViewport?.height || window.innerHeight) - px(cs.paddingTop) - px(cs.paddingBottom));
    const short = H < 520; // sideways phones
    const tight = H < 800; // small phones and laptops
    const gap = W < 640 || tight ? 3 : 6;
    const big = Math.min(W, H) >= 600; // tablets and PCs show the whole hand
    const handK = short ? 1.05 : big ? 1 : 1.15;
    const slotFor = (w) => Math.max(26, Math.min(tight ? 30 : 64, w * 0.45));
    const side = Math.max(short ? 124 : 170, Math.min(360, W * 0.18));
    // try every arrangement: beside = player panels at the sides, flank = link places next to the monster rows
    const options = [];
    for (const beside of [false, true]) {
      // same straight field as the phone; side link places only where height is tiny
      for (const flank of short ? [false, true] : [false]) {
        const cols = flank ? 7 : 5;
        const rows = flank ? 4 : 6;
        const peek = short ? 0.4 : 1; // visible part of my hand
        const across = ((beside ? W - 2 * side - 32 : W) - (cols - 1) * gap - (flank ? 16 : 20)) / cols;
        const hud = tight ? 46 : Math.max(48, slotFor(Math.min(across, H / 12)) * 1.46);
        const taken = beside ? (tight ? 14 : 48) : 2 * hud + (tight ? 66 : 100);
        const extra = big ? (tight ? 10 : 18) : 10; // room under the hand
        const down = (H - taken - extra - (rows + 2) * gap) / ((rows + peek * handK) * 1.46);
        options.push({ beside, flank, cols, rows, peek, taken, cw: Math.floor(Math.min(180, across, down)) });
      }
    }
    // keep link places above the monsters unless the other way gives clearly bigger cards
    const score = (o) => o.cw * (o.flank ? 1 : 1.08);
    const best = options.reduce((a, b) => (score(b) > score(a) ? b : a));
    const cw = Math.max(30, best.cw);
    const hw = Math.floor(cw * handK);
    const spare = H - (best.taken + best.rows * 1.46 * cw + (best.rows + 2) * gap);
    const shown = best.beside ? best.peek : Math.max(best.peek, Math.min(1, spare / (hw * 1.46)));
    board.classList.toggle('dl-wide', best.beside);
    board.classList.toggle('dl-flank', best.flank);
    board.classList.toggle('dl-tight', tight);
    board.dataset.layout = best.beside ? 'side' : 'stack';
    const vars = { '--cw': cw, '--hw': hw, '--gap': gap, '--side': Math.floor(side),
      '--slot': Math.floor(best.beside ? Math.min(84, (side - 16) / 4, cw * 0.75) : slotFor(cw)) };
    Object.entries(vars).forEach(([k, v]) => board.style.setProperty(k, `${v}px`));
    board.style.setProperty('--cols', best.cols);
    board.style.setProperty('--hh', shown);
    this.tickTimer();
  }

  // ------------------------------------------------------------------
  // Fullscreen. The duel ground opens fullscreen BY ITSELF — there is no button
  // on the board any more (the menu button still has a toggle entry).
  // Browsers only allow fullscreen after a user gesture, so: try right away (works
  // when the duel starts straight from a click); if the browser refuses, the first
  // tap / key press inside the duel does it. If the player leaves fullscreen
  // (Esc), we respect that and never nag again for this duel.
  // iPhone Safari has no Fullscreen API: header/bottom bars are already hidden in
  // duels and the arena fills the viewport ("Add to Home Screen" = true fullscreen).
  // ------------------------------------------------------------------

  fsSupported() {
    const el = document.documentElement;
    return !!(document.fullscreenEnabled || document.webkitFullscreenEnabled || el.requestFullscreen || el.webkitRequestFullscreen);
  }

  isFullscreen() { return !!(document.fullscreenElement || document.webkitFullscreenElement); }

  requestFs() {
    if (!this.fsSupported() || this.isFullscreen()) return Promise.resolve(this.isFullscreen());
    const el = document.documentElement;
    const req = el.requestFullscreen || el.webkitRequestFullscreen;
    try {
      return Promise.resolve(req.call(el, { navigationUI: 'hide' })).then(() => true, () => false);
    } catch (e) { return Promise.resolve(false); }
  }

  exitFs() {
    if (!this.isFullscreen()) return;
    try { Promise.resolve((document.exitFullscreen || document.webkitExitFullscreen).call(document)).catch(() => {}); } catch (e) { /* ignore */ }
  }

  bindFullscreen() {
    this._fsUserExit = false;
    this._fsChange = () => {
      // left fullscreen while still in the duel = on purpose (Esc / menu): don't re-open
      if (!this.isFullscreen() && document.getElementById('duel-root')) this._fsUserExit = true;
      this.fitBoard();
    };
    document.addEventListener('fullscreenchange', this._fsChange);
    document.addEventListener('webkitfullscreenchange', this._fsChange);
    if (!this.fsSupported()) return;
    this.requestFs().then((ok) => {
      if (ok || this._fsUserExit || !document.getElementById('duel-root')) return;
      this.armFsOnGesture();
    });
  }

  armFsOnGesture() {
    this.disarmFsOnGesture();
    this._fsArm = () => {
      this.disarmFsOnGesture();
      if (!this._fsUserExit && document.getElementById('duel-root')) this.requestFs();
    };
    // pointerup / keydown are the events browsers accept as a fullscreen gesture
    document.addEventListener('pointerup', this._fsArm, { capture: true });
    document.addEventListener('keydown', this._fsArm, { capture: true });
  }

  disarmFsOnGesture() {
    if (!this._fsArm) return;
    document.removeEventListener('pointerup', this._fsArm, { capture: true });
    document.removeEventListener('keydown', this._fsArm, { capture: true });
    this._fsArm = null;
  }

  // used by the focus-mode menu entry
  toggleFullscreen() {
    this.app.sound?.playSafe('click');
    this.disarmFsOnGesture();
    if (this.isFullscreen()) { this._fsUserExit = true; this.exitFs(); return; }
    this._fsUserExit = false;
    this.requestFs().then((ok) => {
      if (!ok) this.app.ui.showToast('info', this.t('duel.fullscreenBlocked'));
    });
  }

  // ------------------------------------------------------------------
  // three.js FX layer lifecycle
  // ------------------------------------------------------------------

  initFX() {
    this.disposeFX();
    if (this.prefs.fx !== 'off' && !window.THREE) { // lite device: fetch three.js only if effects are turned on
      const s = document.createElement('script');
      s.src = '/vendor/three.min.js';
      s.onload = () => this.initFX();
      document.head.appendChild(s);
    }
    this.fx = (window.THREE && window.DuelFX && this.prefs.fx !== 'off')
      ? new DuelFX().init(document.getElementById('duel-root'), this.prefs.fx)
      : DuelFX.none();
  }

  disposeFX() {
    if (this.fx?.dispose && this.fx.ok) this.fx.dispose();
    this.fx = DuelFX.none();
  }

  // ------------------------------------------------------------------
  // Server messages
  // ------------------------------------------------------------------

  normalizeState(state) {
    if (!state) return state;
    const card = (c) => (c && c.instanceId ? { ...c, id: c.cardId || c.id } : null);
    const side = (p) => ({
      ...p,
      hand: (p.hand || []).map(card),
      graveyard: (p.graveyard || []).map(card),
      banished: (p.banished || []).map(card),
      extraCards: (p.extraCards || []).map(card),
      field: {
        monsterZones: (p.field?.monsterZones || []).map(card),
        spellTrapZones: (p.field?.spellTrapZones || []).map(card),
        extraMonsterZones: (p.field?.extraMonsterZones || []).map(card),
        extraMonsterZones: (p.field?.extraMonsterZones || []).map(card),
        fieldZone: card(p.field?.fieldZone),
      },
    });
    return { ...state, player: side(state.player), opponent: side(state.opponent) };
  }

  handleAIDuelResponse(response) {
    if (!response.success) {
      this.app.ui.showToast('error', response.error || 'Failed to start AI duel');
      return;
    }
    this.duelId = response.duelId;
    this.setState(this.normalizeState(response.initialState));
    if (window.location.hash.startsWith('#duel')) this.render();
    else this.app.router.navigate('#duel/' + response.duelId);
  }

  handleDuelStart(message) {
    this.setState(this.normalizeState(message));
    if (this.duelState?.duelId && !window.location.hash.startsWith('#duel')) {
      this.app.router.navigate('#duel/' + this.duelState.duelId);
    } else if (document.getElementById('duel-root')) {
      this.render();
    }
  }

  // Updates are QUEUED and played one after another, so a chain of 5 effects
  // is watchable instead of a single instant board swap.
  handleDuelUpdate(message) {
    const state = this.normalizeState(message.state);
    if (state?.ended) {
      this.enqueue({ state, events: message.events || [], prompt: message.prompt, end: true });
    } else {
      this.enqueue({ state, events: message.events || [], prompt: message.prompt });
      // fallback sounds when the server sends no structured events
      if (!message.events?.length && message.lastAction) this.playSfx(message.lastAction);
    }
  }

  handleDuelEnd(message) {
    const state = this.normalizeState(message);
    if (document.getElementById('duel-root')) {
      this.enqueue({ state, events: [], prompt: null, end: true });
    } else {
      this.setState(state);
      // the duel finished while the player was on another page (shop / lobby):
      // keep the UI consistent and announce it without the duel-screen modal
      const s = this.duelState;
      const won = s.winnerId && s.winnerId === s.player.userId;
      this.app.ui.showToast(won ? 'success' : 'info', won ? this.t('duel.victory') : this.t('duel.duelFinished'));
      this.app.sound?.playSafe(won ? 'victory' : 'defeat');
    }
  }

  handleReplayResponse() {}

  setState(state) {
    this.prevState = this.duelState;
    this.duelState = state;
    this._nameMap = null; // new cards may be visible now
    if (state?.ended) {
      try { sessionStorage.removeItem('dm_live_duel'); } catch (e) { /* ignore */ }
    }
    this.app.ui.updateDuelFocus?.();
    // practice duel coaching (only active while Learn mode is on)
    if (this.app.learn && this.app.learnPractice) {
      try { this.app.learn.showPracticeHint(state); } catch (e) { /* hints must never break the duel */ }
    }
  }

  playSfx(entry) {
    const map = { summon: 'summon', set: 'set', attack: 'attack', battle: 'damage', effect: 'activate-spell', flip_summon: 'flip-summon', turn_start: 'turn-start', draw: 'draw', end_phase: 'phase-change' };
    const key = String(entry.action || '').toLowerCase();
    this.app.sound?.playSafe(map[key] || 'phase-change');
  }

  // ------------------------------------------------------------------
  // Animation pipeline (update queue + FLIP flights + three.js + sounds)
  // ------------------------------------------------------------------

  // Web Animations helper: no-op where unsupported (old browsers, jsdom) so the game never breaks on an animation
  anim(el, frames, opts) {
    if (!el || typeof el.animate !== 'function' || this.prefs.speed === 'instant') return { finished: Promise.resolve() };
    try { return el.animate(frames, opts); } catch (e) { return { finished: Promise.resolve() }; }
  }
  speed(ms) { return this.prefs.speed === 'instant' ? 0 : this.prefs.speed === 'fast' ? ms * 0.4 : ms; }
  sleep(ms) { const t = this.speed(ms); return t <= 0 ? Promise.resolve() : new Promise((r) => setTimeout(r, t)); }

  tickTimer() {
    if (!document.getElementById('duel-root')) { clearInterval(this.clock); this.clock = null; return; }
    const flank = document.getElementById('dl-board')?.classList.contains('dl-flank');
    const bar = document.querySelector(`#duel-root ${flank ? '.dl-ph' : '.dl-orb'}`);
    if (!bar) return;
    let el = document.querySelector('#duel-root .dl-timer');
    if (!el) { el = document.createElement('span'); el.className = 'dl-timer'; }
    if (el.parentElement !== bar) bar.prepend(el);
    const s = this.duelState;
    el.hidden = !s?.endsAt || s.ended || !!this.isReplay;
    if (el.hidden) return;
    const left = Math.max(0, Math.ceil((s.endsAt - Date.now()) / 1000));
    if (el.textContent === String(left) && el.parentElement.style.getPropertyValue('--p')) return;
    el.textContent = left;
    bar.style.setProperty('--p', left / 90);
    el.classList.toggle('low', left <= 15);
  }

  enqueue(item) {
    // counted from arrival, so animations don't stretch the clock
    if (item.state) item.state.endsAt = Date.now() + (item.state.timeRemaining || 0) * 1000;
    if (this.queuedAttack && item.state?.currentPhase === PHASE.BATTLE) {
      const attack = this.queuedAttack;
      this.queuedAttack = null;
      this.send(attack);
    }
    this.clock ||= setInterval(() => this.tickTimer(), 500);
    this.queue.push(item);
    this.pump();
  }

  async pump() {
    if (this.pumping) return;
    this.pumping = true;
    try {
      while (this.queue.length) {
        const item = this.queue.shift();
        try { await this.apply(item, this.queue.length > 1); } catch (e) { console.error('duel update failed:', e); this.setState(item.state); this.render(); }
      }
    } finally {
      this.pumping = false;
      this.refreshHighlights();
    }
  }

  async apply(item, backlog) {
    if (!document.getElementById('duel-root')) { this.setState(item.state); this.pendingPrompt = item.prompt; return; }
    const ev = item.events || [];
    const mine = !ev.some((e) => this.actorIsOpp(e));
    const quick = mine; // short effects for your own moves, so combos flow // the opponent's moves are never rushed

    if (item.end) {
      this.setState(item.state);
      this.render();
      this.fx.victory?.(document.getElementById('dl-board'));
      this.showEnd();
      return;
    }
    await this.playPre(ev, quick);
    const before = this.snapshot();
    this.setState(item.state);
    this.render();
    const post = this.playPost(ev, before, quick).catch((e) => console.error(e));
    if (!mine) await post; // only the opponent's moves are waited for
    this.handlePrompt(item.prompt);
    this.app.globalPanel?.refreshLog?.();
  }

  // ---------------------------------------------------------------- rects
  rectOf(el) {
    const r = el.getBoundingClientRect();
    return { left: r.left, top: r.top, width: r.width, height: r.height, cx: r.left + r.width / 2, cy: r.top + r.height / 2 };
  }

  snapshot() {
    const cards = new Map();
    document.querySelectorAll('#dl-board .dc[data-iid]').forEach((el) => {
      cards.set(Number(el.dataset.iid), { rect: this.rectOf(el), node: el.cloneNode(true), side: el.dataset.side, hand: !!el.dataset.hand || !!el.dataset.ohand });
    });
    const piles = {};
    document.querySelectorAll('.dl-pile').forEach((p) => { piles[`${p.dataset.side}-${p.dataset.pile}`] = this.rectOf(p.querySelector('.dl-pile-card') || p); });
    const hands = { me: this.rectOf(document.getElementById('my-hand')), opp: this.rectOf(document.getElementById('opp-hand')) };
    return { cards, piles, hands };
  }

  sideOf(playerId) { return playerId && playerId === this.me?.userId ? 'me' : 'opp'; }

  // ---------------------------------------------------------------- before the state changes
  async playPre(events, quick) {
    for (const e of events) {
      if (e.type === 'activate' && e.cardId) await this.cutscene(e, quick);
      else if (e.type === 'attack') await this.attackAnim(e, quick);
    }
  }

  actorIsOpp(e) {
    if (e.playerId) return e.playerId !== this.me?.userId;
    const el = e.instanceId && document.querySelector(`#dl-board .dc[data-iid="${e.instanceId}"]`);
    return el ? el.dataset.side === 'opp' : !this.myTurn;
  }

  // one opponent move, shown big and long enough to read; tap to continue
  announce(text, img, ms = 1400) {
    const root = document.getElementById('duel-root');
    const time = this.speed(ms);
    if (!root || !time) return Promise.resolve();
    const box = document.createElement('div');
    box.className = 'dl-spot';
    box.setAttribute('role', 'status');
    box.innerHTML = `${!img ? '' : img.startsWith('<') ? img : `<img src="${img}" alt="">`}<p dir="auto">${this.esc(text)}</p>`;
    root.appendChild(box);
    return new Promise((resolve) => {
      const done = () => { clearTimeout(timer); box.remove(); resolve(); };
      const timer = setTimeout(done, time);
      box.addEventListener('click', (ev) => { ev.stopPropagation(); done(); });
    });
  }

  // a special monster takes the stage: the board goes quiet and it arrives the way it was summoned
  hero(face, opp, ms = 2100) {
    const root = document.getElementById('duel-root');
    const time = this.speed(opp ? ms * 0.7 : ms * 0.45);
    if (!root || !time || this.prefs.fx === 'off') return Promise.resolve();
    const card = face.card;
    const name = this.ln(card);
    const box = document.createElement('div');
    box.className = `dl-hero cf-hero-${face.theme}`;
    box.innerHTML = `<i class="rays"></i><i class="sigil"></i><div class="card">${face.svg(false)}</div>
      <p dir="auto">${this.esc(opp ? this.t('duel.spot_summon', { card: name }) : name)}<small>${this.esc(this.app.i18n.typeText?.(card) || card.type || '')}</small></p>`;
    root.appendChild(box);
    return new Promise((resolve) => {
      const done = () => { clearTimeout(timer); box.remove(); resolve(); };
      const timer = setTimeout(done, time);
      box.addEventListener('click', (ev) => { ev.stopPropagation(); done(); });
    });
  }

  async attackAnim(e, quick) {
    const atk = document.querySelector(`#dl-board .dc[data-iid="${e.instanceId}"]`);
    if (!atk) return;
    const side = atk.dataset.side;
    const targetEl = e.targetId ? document.querySelector(`#dl-board .dc[data-iid="${e.targetId}"]`) : document.getElementById(`bar-${side === 'me' ? 'opp' : 'me'}`);
    if (!targetEl) return;
    const a = this.rectOf(atk), t = this.rectOf(targetEl);
    const dx = t.cx - a.cx, dy = t.cy - a.cy;
    const card = this.cardByIid(e.instanceId);
    if (side === 'opp') await this.announce(this.t('duel.spot_attack', { card: e.name || this.ln(card || {}) }), card ? this.face(card, true) : '', 1700);
    const dur = side === 'opp' ? 1000 : quick ? 260 : 560;
    this.app.sound?.playSafe('whoosh');
    this.setHint(this.t('duel.attacking', { card: e.name || this.ln(this.cardByIid(e.instanceId) || {}) }));
    atk.style.zIndex = 60;
    this.anim(atk, [
      { transform: 'translate(0,0) scale(1)' },
      { transform: `translate(${-dx * 0.08}px, ${-dy * 0.08}px) scale(1.12)`, offset: 0.25 },
      { transform: `translate(${dx * 0.82}px, ${dy * 0.82}px) scale(1.3)`, offset: 0.55 },
      { transform: 'translate(0,0) scale(1)' },
    ], { duration: dur, easing: 'ease-in-out' });
    this.fx.attack?.(atk, targetEl);
    targetEl?.classList.add('dl-slash');
    setTimeout(() => targetEl?.classList.remove('dl-slash'), 900);
    setTimeout(() => {
      this.fx.hit?.(targetEl);
      this.app.sound?.playSafe(e.targetId ? 'attack' : 'direct-attack');
      this.shake(e.targetId ? 7 : 12);
    }, dur * 0.55);
    await new Promise((r) => setTimeout(r, dur));
    atk.style.zIndex = '';
    this.setHint('');
  }

  async cutscene(e, quick) {
    const box = document.getElementById('dl-cutscene');
    if (!box) return;
    const opp = this.actorIsOpp(e);
    const kind = opp ? this.t('duel.spot_activate', { card: e.name }) : e.reason || 'activate';
    box.innerHTML = `
      <div class="dl-cut-card">${this.face(this.cardByIid(e.instanceId) || { cardId: e.cardId, name: e.name }, true)}<div class="dl-cut-name">${this.esc(e.name)}</div></div>
      <div class="dl-cut-text"><span class="tag">${this.esc(kind)}</span> ${this.esc(e.text || '')}</div>`;
    box.hidden = false;
    box.classList.remove('show');
    void box.offsetWidth; // restart the CSS animation
    box.classList.add('show');
    this.app.sound?.playSafe('cutscene');
    this.fx.activate?.(box, 0x4ad4ff);
    const ms = opp ? 1500 : quick ? 150 : 450; // short, so combos flow
    await new Promise((resolve) => {
      const done = () => { box.removeEventListener('click', done); clearTimeout(t); resolve(); };
      const t = setTimeout(done, this.speed(ms));
      box.addEventListener('click', done, { once: true });
    });
    box.classList.remove('show');
    box.hidden = true;
  }

  // ---------------------------------------------------------------- after the new state is on screen
  async playPost(events, before, quick) {
    const board = document.getElementById('dl-board');
    const anims = [];
    const byIid = (iid) => document.querySelector(`#dl-board .dc[data-iid="${iid}"]`);
    const moves = new Map(); // iid -> move event
    const draws = new Map();
    for (const e of events) {
      if (e.type === 'move') moves.set(e.instanceId, e);
      if (e.type === 'draw') draws.set(e.instanceId, e);
    }

    // 1) cards that exist now: fly from where they were (hand -> zone, zone -> hand, deck -> hand...)
    document.querySelectorAll('#dl-board .dc[data-iid]').forEach((el) => {
      const iid = Number(el.dataset.iid);
      const old = before.cards.get(iid);
      const now = this.rectOf(el);
      let from = old?.rect;
      let pop = false;
      if (!old) {
        const draw = draws.get(iid);
        const mv = moves.get(iid);
        const side = this.sideOf(draw?.playerId ?? mv?.playerId ?? (el.dataset.side === 'me' ? this.me?.userId : 0));
        if (draw) from = before.piles[`${side}-deck`];
        else if (mv && ['grave', 'banished', 'deck', 'extra'].includes(mv.from)) from = before.piles[`${side}-${mv.from === 'grave' ? 'gy' : mv.from}`];
        else pop = true;
      }
      if (from && (Math.abs(from.left - now.left) + Math.abs(from.top - now.top) > 4)) {
        const dx = from.left + from.width / 2 - (now.left + now.width / 2);
        const dy = from.top + from.height / 2 - (now.top + now.height / 2);
        const sc = from.width / now.width;
        const end = getComputedStyle(el).transform;
        const endT = end === 'none' ? '' : end;
        const a = this.anim(el, [
          { transform: `translate(${dx}px, ${dy}px) scale(${sc}) ${endT}`, zIndex: 70 },
          { transform: endT || 'none', zIndex: 70 },
        ], { duration: this.speed(quick ? 220 : 430), easing: 'cubic-bezier(.2,.8,.2,1)' });
        anims.push(a.finished.catch(() => {}));
        if (draws.has(iid)) this.fx.draw?.({ x: from.left + from.width / 2, y: from.top + from.height / 2, rel: false }, el);
      } else if (pop) {
        this.anim(el, [{ transform: `scale(.4) ${getComputedStyle(el).transform === 'none' ? '' : getComputedStyle(el).transform}`, opacity: 0 }, { transform: getComputedStyle(el).transform === 'none' ? 'none' : getComputedStyle(el).transform, opacity: 1 }], { duration: this.speed(260), easing: 'ease-out' });
      }
    });

    // 2) cards that are gone: ghost flies to the pile / is destroyed on the spot
    const ghosts = document.getElementById('dl-ghosts');
    for (const [iid, old] of before.cards) {
      if (byIid(iid) || old.hand && !moves.has(iid)) continue;
      const mv = moves.get(iid);
      const ghost = old.node;
      Object.assign(ghost.style, { position: 'fixed', left: `${old.rect.left}px`, top: `${old.rect.top}px`, width: `${old.rect.width}px`, height: `${old.rect.height}px`, margin: 0, inset: 'auto', zIndex: 65, pointerEvents: 'none' });
      ghosts.appendChild(ghost);
      const ownerSide = this.sideOf(mv?.playerId) || old.side;
      const dest = mv?.to;
      const pileKey = dest === 'grave' ? 'gy' : dest;
      const pile = before.piles[`${ownerSide}-${pileKey}`];
      let dur = quick ? 300 : 700;
      if (mv && (mv.text === 'destroy' || mv.reason === 'battle')) {
        this.fx.destroy?.(ghost);
        this.app.sound?.playSafe('destroy');
        this.shake(8);
        this.anim(ghost, [
          { filter: 'brightness(1)', transform: 'scale(1)' },
          { filter: 'brightness(3) saturate(2)', transform: 'scale(1.12) rotate(3deg)', offset: 0.25 },
          { filter: 'brightness(1.5) sepia(1) hue-rotate(-30deg)', transform: 'scale(1.05) rotate(-3deg)', offset: 0.5 },
          { transform: `translate(${pile ? pile.left + pile.width / 2 - old.rect.cx : 0}px, ${pile ? pile.top + pile.height / 2 - old.rect.cy : 0}px) scale(.35)`, opacity: 0 },
        ], { duration: this.speed(dur), easing: 'ease-in', fill: 'forwards' });
      } else if (dest === 'banished') {
        this.fx.banish?.(ghost);
        this.app.sound?.playSafe('banish');
        this.anim(ghost, [{ opacity: 1, transform: 'scale(1) rotate(0)', filter: 'none' }, { opacity: 0, transform: 'scale(1.4) rotate(120deg)', filter: 'hue-rotate(200deg) brightness(2)' }], { duration: this.speed(dur), fill: 'forwards' });
      } else if (pile) {
        this.app.sound?.playSafe(dest === 'grave' ? 'card-flip' : 'shuffle');
        dur = quick ? 240 : 450;
        this.anim(ghost, [{ transform: 'none', opacity: 1 }, { transform: `translate(${pile.left + pile.width / 2 - old.rect.cx}px, ${pile.top + pile.height / 2 - old.rect.cy}px) scale(.4)`, opacity: 0.3 }], { duration: this.speed(dur), easing: 'ease-in', fill: 'forwards' });
      } else {
        this.anim(ghost, [{ opacity: 1 }, { opacity: 0 }], { duration: this.speed(300), fill: 'forwards' });
      }
      setTimeout(() => ghost.remove(), this.speed(dur) + 80);
      anims.push(new Promise((r) => setTimeout(r, this.speed(Math.min(dur, 500)))));
    }

    // 3) per-event effects on the cards that are now in place
    let extra = 0;
    for (const e of events) {
      const el = e.instanceId ? byIid(e.instanceId) : null;
      switch (e.type) {
        case 'summon':
          if (el) this.fx.summon?.(el, e.text === 'special');
          this.app.sound?.playSafe(e.text === 'special' ? 'special-summon' : 'summon');
          this.feed(this.t(e.text === 'special' ? 'duel.feedSpecial' : 'duel.feedSummon', { who: this.who(e), card: e.name }));
          extra = Math.max(extra, 250);
          break;
        case 'set':
          if (el) this.fx.set?.(el);
          this.app.sound?.playSafe('set');
          this.feed(this.t('duel.feedSet', { who: this.who(e) }));
          break;
        case 'flip':
          if (el) { this.fx.flip?.(el); this.anim(el, [{ transform: 'rotateY(90deg)' }, { transform: 'rotateY(0)' }], { duration: this.speed(280) }); }
          this.app.sound?.playSafe('flip-summon');
          this.feed(this.t('duel.feedFlip', { card: e.name }));
          extra = Math.max(extra, 250);
          break;
        case 'position':
          this.app.sound?.playSafe('card-flip');
          break;
        case 'activate':
          if (el) this.fx.activate?.(el, e.reason === 'continuous' ? 0x6affc0 : 0x4ad4ff);
          this.feed(this.t('duel.feedActivate', { who: this.who(e), card: e.name }));
          break;
        case 'negate':
          if (el) this.fx.negate?.(el);
          this.app.sound?.playSafe('negate');
          this.feed(this.t('duel.feedNegate', { card: e.name || this.t('duel.anEffect') }));
          extra = Math.max(extra, 300);
          break;
        case 'draw':
          this.app.sound?.playSafe('draw');
          break;
        case 'lp': {
          const side = this.sideOf(e.playerId);
          const bar = document.getElementById(`bar-${side}`);
          const n = Math.abs(e.amount);
          if (e.amount < 0) {
            this.floatText(bar, `-${n}`, 'dmg');
            this.fx.hit?.(bar, n >= 2000);
            this.app.sound?.playSafe(n >= 2000 ? 'impact' : 'damage');
            this.shake(Math.min(14, 4 + n / 400));
            this.anim(bar, [{ filter: 'brightness(2.2) saturate(2)' }, { filter: 'none' }], { duration: this.speed(500) });
          } else {
            this.floatText(bar, `+${n}`, 'heal');
            this.fx.heal?.(bar);
            this.app.sound?.playSafe('heal');
          }
          extra = Math.max(extra, 350);
          break;
        }
        case 'attack_negated':
          this.feed(this.t('duel.feedAttackNegated'));
          break;
        case 'phase':
          this.app.sound?.playSafe('phase-change');
          break;
        default: break;
      }
    }
    await Promise.race([Promise.all(anims), new Promise((r) => setTimeout(r, this.speed(900)))]);
    if (extra) await this.sleep(extra);

    // every special monster new on the field gets its entrance, however it was summoned
    this.heroed ||= new Set();
    for (const p of [this.me, this.opp]) {
      for (const card of [...p.field.monsterZones, ...(p.field.extraMonsterZones || [])]) {
        if (!card || card.faceUp === false || this.heroed.has(card.instanceId)) continue;
        const face = new CardFace(card, this.app.i18n);
        if (!face.special) continue;
        this.heroed.add(card.instanceId);
        await this.hero(face, p === this.opp);
      }
    }

    // say what the opponent did and mark the card on the field
    for (const e of events) {
      if (e.type === 'lp') {
        if (e.amount < 0 && this.sideOf(e.playerId) === 'me') await this.announce(this.t('duel.spot_damage', { n: -e.amount }), '', 1700);
        continue;
      }
      if (!['summon', 'set', 'flip', 'position', 'negate'].includes(e.type) || !this.actorIsOpp(e)) continue;
      const el = e.instanceId ? byIid(e.instanceId) : null;
      const card = e.instanceId ? this.cardByIid(e.instanceId) : null;
      if (e.type === 'summon' && card && new CardFace(card).special) continue; // already had its entrance
      if (el) { el.classList.add('dl-just'); setTimeout(() => el.classList.remove('dl-just'), 3500); }
      await this.announce(this.t(`duel.spot_${e.type}`, { card: e.name || (card ? this.ln(card) : '') }), e.type !== 'set' && card ? this.face(card, true) : CARD_BACK);
    }
  }

  who(e) { return e.playerId && e.playerId === this.me?.userId ? this.t('duel.you') : (this.opp?.username || this.t('duel.opponent')); }

  // ---------------------------------------------------------------- small helpers
  floatText(anchor, text, kind) {
    if (!anchor) return;
    const f = document.createElement('div');
    f.className = `dl-float ${kind}`;
    f.textContent = text;
    anchor.appendChild(f);
    setTimeout(() => f.remove(), 1500);
  }

  shake(px = 6) {
    const board = document.getElementById('dl-board');
    if (!board || this.prefs.speed === 'instant') return;
    const k = [];
    for (let i = 0; i < 7; i++) k.push({ transform: `translate(${(Math.random() - 0.5) * px * 2}px, ${(Math.random() - 0.5) * px * 2}px)` });
    k.push({ transform: 'none' });
    this.anim(board, k, { duration: this.speed(320) });
  }

  feed(text, kind = '') {
    if (!text) return;
    const box = document.getElementById('dl-feed');
    if (box) {
      const row = document.createElement('div');
      row.className = `dl-feed-row ${kind}`;
      row.textContent = text;
      box.appendChild(row);
      while (box.children.length > 4) box.firstChild.remove();
      setTimeout(() => row.remove(), 3600);
    }
  }

  announceTurn() {
    const s = this.duelState;
    if (!s || s.ended) return;
    if (this.lastTurnPlayer === undefined) {
      this.setBanner(this.t('duel.duelStart'), 'mine');
      this.app.sound?.playSafe('turn-banner');
    } else if (this.lastTurnPlayer !== s.currentTurn) {
      this.setBanner(this.myTurn ? this.t('duel.turnBannerMine') : this.t('duel.turnBannerTheirs'), this.myTurn ? 'mine' : 'theirs');
      this.app.sound?.playSafe('turn-banner');
      this.fx.ring?.(document.getElementById('dl-banner'), { color: this.myTurn ? 0x4a8bff : 0xff5a4a, radius: 260, life: 0.8 });
    }
    this.lastTurnPlayer = s.currentTurn;
  }

  setBanner(text, kind = '') {
    const b = document.getElementById('dl-banner');
    if (!b || !text) return;
    b.textContent = text;
    b.className = `dl-banner show ${kind}`;
    clearTimeout(this._bt);
    this._bt = setTimeout(() => b.classList.remove('show'), this.speed(1400) || 400);
  }

  // ------------------------------------------------------------------
  // Rendering
  // ------------------------------------------------------------------

  get me() { return this.duelState?.player; }
  get opp() { return this.duelState?.opponent; }
  get myTurn() { const s = this.duelState; return !!s && !s.ended && s.currentTurn === s.player.userId; }
  get phase() { return this.duelState?.currentPhase; }
  get inMain() { return this.phase === PHASE.BATTLE || this.phase === PHASE.MAIN_1 || this.phase === PHASE.MAIN_2; }

  render() {
    const s = this.duelState;
    if (!s || !document.getElementById('duel-root')) return;
    this.clock ||= setInterval(() => this.tickTimer(), 500);
    this.fitBoard();

    if (!s.ended && !this.isReplay) this.app.sound?.duelMood(s);
    this.renderBar('me', s.player);
    this.renderBar('opp', s.opponent);
    this.renderField('me', s.player);
    this.renderField('opp', s.opponent);
    this.renderPiles('me', s.player);
    this.renderPiles('opp', s.opponent);
    this.renderHands();
    document.querySelectorAll('#my-hand .dc').forEach((el, i) => el.style.setProperty('--i', i)); // hand fan
    this.renderPhase();
    this.renderLog();
    this.announceTurn();
    this.renderChain();
    this.renderWaiting();
    this.updateMood();
    this.refreshHighlights();

    // keep the pinned card info in sync with state changes
    if (this.pinned && document.getElementById('dl-info-modal')?.hidden === false) {
      const fresh = this.cardByIid(this.pinned.instanceId);
      if (fresh) this.showCardInfo(fresh, true);
    }

    this.prevTurn = s.currentTurn;
  }

  renderBar(side, p) {
    const bar = document.getElementById(`bar-${side}`);
    if (!bar) return;
    bar.querySelector('[data-name]').textContent = p.username || (side === 'opp' ? this.t('duel.opponent') : this.t('duel.you'));
    const avatar = bar.querySelector('[data-avatar]');
    const url = p.avatarUrl || p.avatar_url || '/assets/avatars/default.png?v=2';
    if (avatar.getAttribute('src') !== url) avatar.src = url;
    bar.querySelector('[data-hand]').textContent = p.hand.length;
    bar.querySelector('[data-deck]').textContent = p.deck?.count ?? 0;
    bar.querySelector('[data-banished]').textContent = p.banished.length;

    const turn = bar.querySelector('[data-turn]');
    const active = this.duelState.currentTurn === p.userId && !this.duelState.ended;
    turn.className = 'dl-turn-dot' + (active ? ' on' : '');
    turn.textContent = active ? 'TURN' : '';
    bar.classList.toggle('active', active);

    const lp = Math.max(0, p.lifePoints);
    const key = `lp-${side}`;
    const before = this[key] ?? lp;
    this.tweenLp(bar.querySelector('[data-lp]'), before, lp);
    if (before !== lp) this.floatText(bar, lp < before ? `-${before - lp}` : `+${lp - before}`, lp < before ? 'dmg' : 'heal');
    if (lp < before) this.hit();
    this[key] = lp;

    const fill = bar.querySelector('[data-lpfill]');
    fill.style.width = `${Math.min(100, (lp / MAX_LP_BAR) * 100)}%`;
    fill.className = 'dl-lp-fill' + (lp <= 2000 ? ' low' : lp <= 4000 ? ' mid' : '');
  }

  tweenLp(el, from, to) {
    if (!el) return;
    cancelAnimationFrame(el._raf);
    if (from === to) { el.textContent = to; return; }
    const start = performance.now();
    const step = (t) => {
      const k = Math.min(1, (t - start) / 600);
      el.textContent = Math.round(from + (to - from) * k);
      if (k < 1) el._raf = requestAnimationFrame(step);
    };
    el._raf = requestAnimationFrame(step);
  }

  zoneEl(side, row, index) {
    return document.querySelector(`.dl-zone[data-side="${side}"][data-row="${row}"][data-index="${index}"]`);
  }

  renderField(side, p) {
    const fill = (row, list) => list.forEach((card, i) => this.fillZone(this.zoneEl(side, row, i), card, side));
    fill('mon', p.field.monsterZones);
    fill('st', p.field.spellTrapZones);
    fill('emz', p.field.extraMonsterZones || []);
    this.fillZone(this.zoneEl(side, 'field', 0), p.field.fieldZone, side);
  }

  // sparks where a card lands
  burst(zone, side) {
    if (this.prefs.fx === 'off') return;
    const box = document.createElement('span');
    box.className = `dl-burst ${side}`;
    box.innerHTML = Array.from({ length: 14 }, (_, i) => `<i style="--a:${i * 26}deg"></i>`).join('');
    zone.appendChild(box);
    setTimeout(() => box.remove(), 900);
  }

  // screen shake and red flash when life points drop
  hit() {
    const root = document.getElementById('duel-root');
    if (!root || this.prefs.fx === 'off') return;
    root.classList.remove('dl-hit');
    void root.offsetWidth;
    root.classList.add('dl-hit');
  }

  fillZone(zone, card, side) {
    if (!zone) return;
    const old = zone.querySelector('.dc');
    const sig = card ? this.app.i18n.lang + side + JSON.stringify(card) : '';
    zone.classList.toggle('occupied', !!card);
    if (card && old && old._sig === sig) { old.className = old._cls; old.removeAttribute('style'); return; }
    old?.remove();
    if (!card) return;
    const el = this.cardEl(card, { side, zone: true });
    el._sig = sig;
    el._cls = el.className;
    if (!this.seen.has(card.instanceId)) { el.classList.add('pop'); this.burst(zone, side); }
    zone.appendChild(el);
  }

  renderPiles(side, p) {
    const set = (kind, count, topCard) => {
      // piles exist twice (field rows on phones, side gutters on wide screens)
      document.querySelectorAll(`.dl-pile[data-side="${side}"][data-pile="${kind}"]`).forEach((el) => {
        el.querySelector('[data-count]').textContent = count;
        el.classList.toggle('empty', count === 0);
        const img = el.querySelector('img');
        const src = kind === 'gy' && topCard ? this.imgUrl(topCard, 'cropped') : CARD_BACK;
        if (img.dataset.want !== src) {
          img.dataset.want = src;
          img.onerror = () => { img.onerror = null; img.src = CARD_BACK; };
          img.src = src;
        }
      });
    };
    set('deck', p.deck?.count ?? 0);
    set('gy', p.graveyard.length, p.graveyard[p.graveyard.length - 1]);
    set('extra', p.isYou ? p.extraCards.length : (p.extraDeck?.count ?? 0));
  }

  renderHands() {
    const mine = document.getElementById('my-hand');
    const sig = this.app.i18n.lang + JSON.stringify(this.me.hand) + this.opp.hand.length;
    if (mine._sig === sig && mine.childElementCount === this.me.hand.length) {
      mine.querySelectorAll('.selected').forEach((n) => n.classList.remove('selected'));
      return;
    }
    mine._sig = sig;
    mine.innerHTML = '';
    this.me.hand.forEach((c) => { const el = this.cardEl(c, { side: 'me', hand: true }); if (!this.seen.has(c.instanceId)) el.classList.add('deal'); mine.appendChild(el); });
    mine.style.setProperty('--n', this.me.hand.length);

    const theirs = document.getElementById('opp-hand');
    theirs.innerHTML = '';
    for (let i = 0; i < this.opp.hand.length; i++) {
      const back = document.createElement('div');
      back.className = 'dc dc-back dc-mini';
      back.innerHTML = `<img src="${CARD_BACK}" alt="">`;
      theirs.appendChild(back);
    }
    theirs.style.setProperty('--n', this.opp.hand.length);

    // remember everything on the board so only NEW cards animate next render
    const all = [...this.me.hand, ...this.me.field.monsterZones, ...this.me.field.spellTrapZones, ...this.me.field.extraMonsterZones, this.me.field.fieldZone,
      ...this.opp.field.monsterZones, ...this.opp.field.spellTrapZones, ...this.opp.field.extraMonsterZones, this.opp.field.fieldZone];
    this.seen = new Set(all.filter(Boolean).map((c) => c.instanceId));
  }

  renderPhase() {
    const s = this.duelState;
    document.querySelectorAll('.dl-phase').forEach((el) => {
      el.classList.toggle('on', Number(el.dataset.phase) === s.currentPhase);
    });
    const label = document.getElementById('dl-turn-label');
    label.className = 'dl-turn-label ' + (s.ended ? 'ended' : this.myTurn ? 'mine' : 'theirs');
    label.innerHTML = s.ended ? `<i class="fa-solid fa-flag-checkered"></i> ${this.t('duel.duelFinished')}`
      : this.myTurn ? `<i class="fa-solid fa-circle-play"></i> ${this.t('duel.yourTurn')}` : `<i class="fa-solid fa-hourglass-half"></i> ${this.t('duel.opponentTurn')}`;

    const phase = PHASE_CHIPS.find((p) => p.id === s.currentPhase);
    if (phase && !s.ended) label.insertAdjacentHTML('beforeend', `<small>${this.t(phase.key)}</small>`);

    document.getElementById('btn-next').disabled = !this.myTurn;
    document.getElementById('dl-board').classList.toggle('their-turn', !this.myTurn && !s.ended);
  }

  // The duel log lives in the ONE global panel now (minimized: the arena shows
  // only a small fading feed of the latest actions). Entries stay localized.
  renderLog() {
    const icons = { summon: 'fa-wand-sparkles', set: 'fa-eye-slash', attack: 'fa-khanda', battle: 'fa-burst', effect: 'fa-bolt', turn_start: 'fa-circle-play', end_phase: 'fa-forward', surrender: 'fa-flag' };
    this.logEntries = (this.duelState.actionLog || []).slice(-120).map((e) => {
      const icon = icons[String(e.action).toLowerCase()] || 'fa-circle';
      const text = this.esc(e.details ? this.localizeLogText(e.details) : String(e.action || ''));
      return { icon, player: this.esc(e.playerName), text };
    });
    this.app.globalPanel?.refreshLog?.();
  }

  updateMood() {
    // background colour: blue on your turn, red on the opponent's; red vignette + heartbeat when you are low
    this.fx.setMood?.(this.myTurn ? 0x3a6bff : 0xc0392b);
    const low = this.me && this.me.lifePoints > 0 && this.me.lifePoints <= 2000 && !this.duelState.ended;
    document.getElementById('dl-vignette')?.classList.toggle('low', low);
    clearInterval(this._lowTimer);
    if (low) this._lowTimer = setInterval(() => this.app.sound?.playSafe('lp-warning'), 2400);
  }

  // ---- cards -----------------------------------------------------------------

  face(card, full) { return new CardFace(card, this.app.i18n).svg(full); }

  imgUrl(card, size = 'normal') {
    const id = card.cardId || card.id;
    const folder = size === 'small' ? 'cards_small' : size === 'cropped' ? 'cards_cropped' : 'cards';
    return id ? `${window.DM_IMG || '/card-images'}/${folder}/${id}.jpg` : CARD_BACK;
  }

  kind(card) {
    if (card.isSpell || /spell/i.test(card.type || '')) return 'spell';
    if (card.isTrap || /trap/i.test(card.type || '')) return 'trap';
    const f = String(card.frameType || '').toLowerCase();
    return ['normal', 'effect', 'ritual', 'fusion', 'synchro', 'xyz', 'link', 'token'].includes(f.replace('_pendulum', '')) ? f.replace('_pendulum', '') : 'effect';
  }

  // Cards always render a readable text frame; the artwork loads on top and simply
  // falls back to the frame if the image CDN is unreachable.
  cardEl(card, { side, zone = false, hand = false } = {}) {
    const el = document.createElement('div');
    const hidden = !card.cardId && !card.name || card.name === '???';
    const faceDown = (zone && card.faceDown) || hidden;
    el.className = `dc dc-${faceDown ? 'back' : this.kind(card)}`;
    el.dataset.iid = card.instanceId;
    el.dataset.side = side;
    if (hand) el.dataset.hand = '1';
    if (zone && card.inDefense) el.classList.add('def');
    if (card.hasAttacked && side === 'me') el.classList.add('attacked');

    if (faceDown) {
      el.innerHTML = `<img src="${CARD_BACK}" alt="Face-down card">`;
      return el;
    }
    el.appendChild(this.faceNode(card));
    return el;
  }

  // Build and parse each card face once; later uses clone it
  faceNode(card) {
    const key = this.app.i18n.lang + JSON.stringify(card);
    this._faces ||= new Map();
    let t = this._faces.get(key);
    if (!t) {
      t = document.createElement('template');
      t.innerHTML = this.face(card);
      if (this._faces.size >= 150) this._faces.delete(this._faces.keys().next().value);
      this._faces.set(key, t);
    }
    return t.content.cloneNode(true);
  }

  cardByIid(iid) {
    const id = Number(iid);
    const s = this.duelState;
    if (!s) return null;
    for (const p of [s.player, s.opponent]) {
      const pools = [p.hand, p.graveyard, p.banished, p.extraCards, p.field.monsterZones, p.field.extraMonsterZones, p.field.spellTrapZones, [p.field.fieldZone]];
      for (const pool of pools) { const c = pool.find((x) => x && x.instanceId === id); if (c) return c; }
    }
    return null;
  }

  // ------------------------------------------------------------------
  // Card information — the info tab is GONE; clicking ANY card opens this
  // (right-click / long-press works too; own cards on their turn get a menu
  // whose first entry is "Info").
  // ------------------------------------------------------------------

  showCardInfo(card, keep = false) {
    const m = document.getElementById('dl-modal');
    if (!m || !card) return;
    if (!keep) this.pinned = card;
    if (!card.name || card.name === '???') {
      this.modal(`<div class="dl-modal-card dl-info-card"><div class="dl-modal-head"><h3><i class="fa-solid fa-eye-slash"></i> ${this.t('duel.hiddenCard')}</h3><button class="dl-icon-btn" data-close><i class="fa-solid fa-xmark"></i></button></div><p class="dl-empty">${this.t('duel.hiddenCardMsg')}</p></div>`);
      return;
    }
    const mon = card.isMonster;
    const i18n = this.app.i18n;
    const tags = [
      i18n.typeText(card) || card.type,
      card.attribute ? (i18n.attributeText(card.attribute) || card.attribute) : '',
      card.race ? (i18n.raceText(card.race) || card.race) : '',
      mon ? `Lv ${card.level}` : '',
    ].filter(Boolean).map((x) => `<span class="tag">${this.esc(x)}</span>`).join('');
    this.modal(`
      <div class="dl-modal-card dl-info-card">
        <div class="dl-modal-head"><h3><i class="fa-solid fa-circle-info"></i> ${this.t('duel.cardInfo')}</h3><button class="dl-icon-btn" data-close><i class="fa-solid fa-xmark"></i></button></div>
        <div class="dl-info-body">
          <div class="dl-info-img">${this.face(card, true)}</div>
          <div class="dl-info-text">
            <h3 class="dl-info-name">${this.esc(this.ln(card))}</h3>
            <div class="dl-preview-meta">${tags}</div>
            ${mon ? `<div class="dl-preview-stats"><span><i class="fa-solid fa-khanda"></i> ATK ${card.atk}</span><span><i class="fa-solid fa-shield"></i> DEF ${card.def}</span></div>` : ''}
            <p class="dl-preview-desc" dir="auto">${this.esc(i18n.cardDesc(card) || card.desc || '')}</p>
            ${this.scriptedEffects(card)}
          </div>
        </div>
      </div>`);
    this.app.sound?.playSafe('click');
  }

  async loadScriptInfo() {
    if (this.scriptInfo || this._loadingInfo) return;
    this._loadingInfo = true;
    try { this.scriptInfo = await (await fetch('/card-scripts.json')).json(); } catch (e) { this.scriptInfo = {}; }
  }

  // Effect list from the compiled Lua scripts; tells players when a card's effect is not implemented yet
  scriptedEffects(card) {
    const info = this.scriptInfo?.[card.cardId];
    const labels = { activate: 'duel.fx.activate', ignition: 'duel.fx.ignition', quick: 'duel.fx.quick', trigger: 'duel.fx.trigger', continuous: 'duel.fx.continuous' };
    if (info?.effects?.length) {
      return `<div class="dl-effects"><h4><i class="fa-solid fa-bolt"></i> ${this.t('duel.effects')}</h4>${info.effects.map((e) => `<div class="dl-effect"><span class="tag">${this.t(labels[e.kind] || e.kind)}</span> ${this.esc(e.description || '')}</div>`).join('')}</div>`;
    }
    const hasText = card.isSpell || card.isTrap || /effect/i.test(card.type || '');
    return hasText ? `<div class="dl-effects dl-effects-missing"><i class="fa-solid fa-triangle-exclamation"></i> ${this.t('duel.noScript')}</div>` : '';
  }

  hasEffect(card) {
    return !!(this.scriptInfo && this.scriptInfo[card.cardId]?.effects?.some((e) => e.kind === 'ignition' || e.kind === 'quick'));
  }

  // ------------------------------------------------------------------
  // Prompts (card effects asking this player to decide)
  // ------------------------------------------------------------------

  handlePrompt(p) {
    const box = document.getElementById('dl-prompt');
    if (!box) return;
    if (!p || !p.type) {
      if (this.promptId) { this.promptId = null; box.hidden = true; box.innerHTML = ''; clearInterval(this._promptTimer); }
      return;
    }
    if (this.promptId === p.promptId) return; // same prompt re-sent with a state update: keep the user's selection
    this.promptId = p.promptId;
    this.closeMenu();
    this.cancelMode();
    this.showPrompt(p, box);
    this.app.sound?.playSafe('notification');
  }

  answerPrompt(p, extra) {
    this.promptId = null;
    clearInterval(this._promptTimer);
    const box = document.getElementById('dl-prompt');
    box.hidden = true;
    box.innerHTML = '';
    this.app.ws.sendPromptResponse({ type: p.type, promptId: p.promptId, ...extra });
  }

  showPrompt(p, box) {
    const source = p.source && p.source.instanceId ? { ...p.source, id: p.source.cardId } : null;
    const head = `
      <div class="dl-prompt-head">
        ${source ? `<div class="dl-prompt-src">${this.face(source)}</div>` : ''}
        <div><div class="dl-prompt-title">${this.esc(source ? this.ln(source) : this.t('duel.yourDecision'))}</div><div class="dl-prompt-msg">${this.esc(p.message || '')}</div></div>
        <span class="dl-prompt-timer" id="dl-prompt-timer"></span>
      </div>`;
    let body = '';

    if (p.type === PROMPT.SELECT_CARD) {
      const sc = p.selectCard;
      const min = sc.minSelect || 0, max = sc.maxSelect || 1;
      body = `<div class="dl-grid dl-prompt-grid" id="dl-prompt-grid"></div>
        <div class="dl-prompt-actions"><span id="dl-prompt-count">0 / ${max}</span><button class="dl-btn dl-btn-primary" id="dl-prompt-ok" disabled><i class="fa-solid fa-check"></i> ${this.t('duel.confirm')}</button></div>`;
      box.innerHTML = `<div class="dl-modal-card dl-prompt-card">${head}${body}</div>`;
      const grid = box.querySelector('#dl-prompt-grid');
      const picked = new Set();
      const update = () => {
        box.querySelector('#dl-prompt-count').textContent = `${picked.size} / ${max}` + (min > 1 ? ` ${this.t('duel.minN', { n: min })}` : '');
        box.querySelector('#dl-prompt-ok').disabled = picked.size < min || picked.size > max;
      };
      for (const raw of sc.cards) {
        const card = { ...raw, id: raw.cardId, faceDown: false };
        const wrap = document.createElement('div');
        wrap.className = 'dl-grid-item';
        const el = this.cardEl(card, { side: 'me' });
        el.removeAttribute('data-iid'); // prompt cards are picked, not played
        wrap.appendChild(el);
        wrap.insertAdjacentHTML('beforeend', `<div class="dl-grid-name">${this.esc(this.ln(card))}</div>`);
        const info = document.createElement('button'); // iPhones have no right-click
        info.type = 'button';
        info.className = 'dl-grid-info';
        info.innerHTML = '<i class="fa-solid fa-circle-info" aria-hidden="true"></i>';
        info.setAttribute('aria-label', 'Card info');
        info.addEventListener('click', (e) => { e.stopPropagation(); this.showCardInfo(card, true); });
        wrap.appendChild(info);
        wrap.addEventListener('contextmenu', (e) => { e.preventDefault(); this.showCardInfo(card, true); });
        wrap.addEventListener('click', () => {
          if (picked.has(card.instanceId)) { picked.delete(card.instanceId); el.classList.remove('picked'); }
          else if (max === 1) { picked.clear(); grid.querySelectorAll('.picked').forEach((n) => n.classList.remove('picked')); picked.add(card.instanceId); el.classList.add('picked'); }
          else if (picked.size < max) { picked.add(card.instanceId); el.classList.add('picked'); }
          update();
        });
        grid.appendChild(wrap);
      }
      update();
      box.querySelector('#dl-prompt-ok').onclick = () => this.answerPrompt(p, { selectedCardIds: [...picked] });
    } else if (p.type === PROMPT.CHAIN) {
      body = `<div class="dl-prompt-options">${p.chainOptions.map((o, i) => `<button class="dl-btn dl-btn-primary dl-opt" data-i="${i}"><i class="fa-solid fa-bolt"></i> ${this.esc(o.description)}</button>`).join('')}
        <button class="dl-btn dl-opt-pass" id="dl-pass"><i class="fa-solid fa-forward"></i> ${this.t('duel.pass')}</button></div>`;
      box.innerHTML = `<div class="dl-modal-card dl-prompt-card">${head}${body}</div>`;
      box.querySelectorAll('.dl-opt').forEach((b) => { b.onclick = () => this.answerPrompt(p, { yes: true, selectedEffectIndex: Number(b.dataset.i) }); });
      box.querySelector('#dl-pass').onclick = () => this.answerPrompt(p, { yes: false });
    } else if (p.type === PROMPT.SELECT_EFFECT) {
      body = `<div class="dl-prompt-options">${p.selectEffect.effects.map((o) => `<button class="dl-btn dl-opt" data-i="${o.index}" ${o.canActivate ? '' : 'disabled'}>${this.esc(o.description)}</button>`).join('')}</div>`;
      box.innerHTML = `<div class="dl-modal-card dl-prompt-card">${head}${body}</div>`;
      box.querySelectorAll('.dl-opt').forEach((b) => { b.onclick = () => this.answerPrompt(p, { selectedEffectIndex: Number(b.dataset.i) }); });
    } else if (p.type === PROMPT.SELECT_POSITION) {
      body = `<div class="dl-prompt-options"><button class="dl-btn dl-btn-primary" id="pos-atk"><i class="fa-solid fa-khanda"></i> ${this.t('duel.attackPosition')}</button><button class="dl-btn" id="pos-def"><i class="fa-solid fa-shield"></i> ${this.t('duel.defensePosition')}</button></div>`;
      box.innerHTML = `<div class="dl-modal-card dl-prompt-card">${head}${body}</div>`;
      box.querySelector('#pos-atk').onclick = () => this.answerPrompt(p, { toDefense: false });
      box.querySelector('#pos-def').onclick = () => this.answerPrompt(p, { toDefense: true });
    } else {
      body = `<div class="dl-prompt-options"><button class="dl-btn dl-btn-primary" id="yn-yes"><i class="fa-solid fa-check"></i> ${this.t('duel.yes')}</button><button class="dl-btn" id="yn-no"><i class="fa-solid fa-xmark"></i> ${this.t('duel.no')}</button></div>`;
      box.innerHTML = `<div class="dl-modal-card dl-prompt-card">${head}${body}</div>`;
      box.querySelector('#yn-yes').onclick = () => this.answerPrompt(p, { yes: true });
      box.querySelector('#yn-no').onclick = () => this.answerPrompt(p, { yes: false });
    }

    box.hidden = false;
    if (source) {
      const read = document.createElement('button');
      read.type = 'button';
      read.className = 'btn btn-secondary btn-sm';
      read.innerHTML = `<i class="fa-solid fa-circle-info" aria-hidden="true"></i> ${this.esc(this.ln(source))}`;
      read.addEventListener('click', () => this.showCardInfo(source, true));
      box.appendChild(read);
    }
    let left = p.timeout || 60;
    const timer = box.querySelector('#dl-prompt-timer');
    const tick = () => { if (timer) timer.textContent = `${left--}s`; };
    tick();
    clearInterval(this._promptTimer);
    this._promptTimer = setInterval(tick, 1000);
  }

  renderChain() {
    const box = document.getElementById('dl-chain');
    const chain = this.duelState.chain || [];
    box.hidden = !chain.length;
    if (!chain.length) { box.innerHTML = ''; return; }
    box.innerHTML = `<div class="dl-chain-title"><i class="fa-solid fa-link"></i> ${this.t('duel.chain')}</div>` + chain.map((l, i) =>
      `<div class="dl-chain-link ${l.playerId === this.me.userId ? 'mine' : 'theirs'} ${l.negated ? 'negated' : ''}"><b>${i + 1}</b> ${this.esc(l.name)}</div>`).reverse().join('');
  }

  renderWaiting() {
    const w = document.getElementById('dl-wait');
    const s = this.duelState;
    const other = s.promptPlayer && s.promptPlayer !== this.me.userId;
    w.hidden = !other;
    if (other) w.innerHTML = `<i class="fa-solid fa-hourglass-half"></i> ${this.esc(this.t(s.promptText ? 'duel.isDecidingText' : 'duel.isDeciding', { name: this.opp.username, text: s.promptText || '' }))}`;
  }

  // ------------------------------------------------------------------
  // Interaction
  // ------------------------------------------------------------------

  onClick(e) {
    if (this._justDragged) return;
    // menu buttons
    const act = e.target.closest('[data-act]');
    if (act) return this.runMenuAction(act.dataset.act, act.dataset.iid);

    if (e.target.closest('#dl-menu') || e.target.closest('#dl-settings')) return;
    const pref = e.target.closest('[data-pref]');
    if (pref) return this.setPref(pref.dataset.pref, pref.dataset.val);
    const closeBtn = e.target.closest('[data-close]');
    if (closeBtn) return this.closeModal();

    const zone = e.target.closest('.dl-zone');
    if (zone && this.mode === 'place') return this.placeAt(zone);

    const pile = e.target.closest('[data-pile]');
    if (pile) return this.openPile(pile.dataset.side, pile.dataset.pile);

    const cardEl = e.target.closest('.dc[data-iid]');
    if (cardEl && !cardEl.closest('#dl-prompt')) {
      const card = this.cardByIid(cardEl.dataset.iid);
      if (!card) return;
      this.pinned = card;
      return this.onCardClick(card, cardEl);
    }

    if (e.target.closest('#btn-cancel-mode')) return this.cancelMode();
    this.closeMenu();
    this.closeSettings();
  }

  onKey(e) {
    if (!document.getElementById('duel-root')) { document.removeEventListener('keydown', this._keys); return; }
    if (e.key === 'Escape') { this.cancelMode(); this.closeMenu(); this.closeModal(); this.closeSettings(); this.hideZoom(); }
    else if (e.key === 'e' || e.key === 'E') { if (this.myTurn) this.endTurn(); }
  }

  onCardClick(card, el) {
    if (this.isReplay || !this.duelState || this.duelState.ended) return;
    if (this.pumping) return; // animations are playing

    // tribute selection
    if (this.mode === 'tribute') {
      if (card.instanceId && el.dataset.side === 'me' && !el.dataset.hand && card.isMonster) this.toggleTribute(card);
      return;
    }
    // material selection for an Xyz / Synchro / Link Summon
    if (this.mode === 'materials') {
      if (card.instanceId && el.dataset.side === 'me' && !el.dataset.hand && card.isMonster && card.faceUp) this.toggleMaterial(card);
      return;
    }
    // choosing an attack target
    if (this.mode === 'attack') {
      if (el.dataset.side === 'opp' && card.isMonster) this.attack(this.pending.attacker, card);
      else this.cancelMode();
      return;
    }
    // choosing a zone for the summoned card
    if (this.mode === 'place') {
      if (card.instanceId === this.pending.card.instanceId) this.placeAt(null); else this.cancelMode();
      return;
    }

    if (el.dataset.side !== 'me') return this.showCardInfo(card);
    if (!this.myTurn) { this.app.ui.showToast('info', this.t('duel.waitTurn')); return this.showCardInfo(card); }
    this.openMenu(card, el);
  }

  // Options for a card depend on the phase and what the engine allows
  optionsFor(card) {
    const s = this.duelState;
    const me = this.me;
    const opts = [];
    const add = (act, icon, label, ok = true, why = '') => opts.push({ act, icon, label, ok, why });
    // info is ALWAYS available: the removed info tab lives here now
    add('info', 'fa-circle-info', this.t('duel.actInfo'));
    const effectBtn = (label = this.t('duel.actActivateEffect')) => add('activate', 'fa-bolt', label, !!card.canActivate, card.canActivate ? '' : this.t('duel.whyConditions'));

    if (me.hand.some((c) => c.instanceId === card.instanceId)) {
      if (card.isMonster) {
        const tributes = card.level >= 7 ? 2 : card.level >= 5 ? 1 : 0;
        const have = me.field.monsterZones.filter(Boolean).length;
        const free = me.field.monsterZones.some((z) => !z);
        const reason = !this.inMain ? this.t('duel.whyMain') : me.normalSummoned ? this.t('duel.whySummoned') : (!free && !tributes) ? this.t('duel.whyNoMonZone') : have < tributes ? this.t('duel.whyTributes', { n: tributes }) : '';
        add('summon', 'fa-wand-sparkles', tributes ? this.t('duel.actTributeSummon', { n: tributes }) : this.t('duel.actSummon'), !reason, reason);
        add('set', 'fa-eye-slash', this.t('duel.actSet'), !reason && card.level < 5, card.level >= 5 ? this.t('duel.whyHighLevel') : reason);
        if (card.isPendulum) {
          const pWhy = !this.inMain ? this.t('duel.whyMain') : !(this.me.field.spellTrapZones[0] === null || this.me.field.spellTrapZones[4] === null) ? this.t('duel.whyNoPendZone') : '';
          add('pendulum', 'fa-atom', this.t('duel.actPendulumZone'), !pWhy, pWhy);
        }
        if (card.canActivate) effectBtn();
      } else {
        const stFree = me.field.spellTrapZones.some((z) => !z) || card.isField;
        const reason = !this.inMain ? this.t('duel.whyMain') : !stFree ? this.t('duel.whyNoSTZone') : '';
        if (card.isSpell) effectBtn(this.t('duel.actActivate'));
        add('set', 'fa-eye-slash', this.t('duel.actSet'), !reason, reason);
      }
    } else if ([...me.field.monsterZones, ...(me.field.extraMonsterZones || [])].some((z) => z && z.instanceId === card.instanceId)) {
      if (!card.faceUp || card.faceDown) {
        add('flip', 'fa-rotate', this.t('duel.actFlip'), this.inMain && card.canChangePosition, this.inMain ? this.t('duel.whySetTurn') : this.t('duel.whyMain'));
      } else {
        const mainWhy = this.inMain ? (card.canChangePosition ? '' : this.t('duel.whyCantChange')) : this.t('duel.whyMain');
        add('position', card.inDefense ? 'fa-khanda' : 'fa-shield', card.inDefense ? this.t('duel.actToAttack') : this.t('duel.actToDefense'), !mainWhy, mainWhy);
        const atkWhy = this.phase !== PHASE.BATTLE && this.phase !== PHASE.MAIN_1 ? this.t('duel.whyBattle') : !s.canBattle ? this.t('duel.whyFirstTurn') : card.inDefense ? this.t('duel.whyDefense') : card.hasAttacked ? this.t('duel.whyAttacked') : '';
        add('attack', 'fa-burst', this.t('duel.actAttack'), !atkWhy, atkWhy);
        if (card.canActivate || this.hasEffect(card)) effectBtn();
      }
    } else if (me.field.spellTrapZones.some((z) => z && z.instanceId === card.instanceId) || (me.field.fieldZone && me.field.fieldZone.instanceId === card.instanceId)) {
      if (card.isPendulum && card.faceUp && me.field.spellTrapZones.some((z) => z && z.instanceId === card.instanceId && (z.locationIndex === 0 || z.locationIndex === 4))) {
        add('pendulumSummon', 'fa-atom', this.t('duel.actPendulumSummon'), !!(this.inMain && this.pendulumScales()), this.inMain ? this.t('duel.whyNoScales') : this.t('duel.whyMain'));
      }
      if (card.canActivate || !card.faceUp) effectBtn(this.t('duel.actActivate'));
    } else if (me.graveyard.some((c) => c.instanceId === card.instanceId) && card.canActivate) {
      effectBtn();
    }
    return opts;
  }

  openMenu(card, el, zone = null) {
    let opts = this.optionsFor(card);
    if (zone) opts = opts.filter((o) => ['info', 'summon', 'set', 'activate'].includes(o.act));
    const menu = document.getElementById('dl-menu');
    if (!opts.length) return this.closeMenu();
    this.menuZone = zone;
    menu.innerHTML = `
      <div class="dl-menu-title">${this.esc(this.ln(card))}</div>
      ${opts.map((o) => `<button type="button" class="dl-menu-btn" data-act="${o.act}" data-iid="${card.instanceId}" ${o.ok ? '' : 'disabled'} title="${this.esc(o.why)}"><i class="fa-solid ${o.icon}"></i><span>${o.label}</span>${o.ok ? '' : `<small>${this.esc(o.why)}</small>`}</button>`).join('')}`;
    menu.hidden = false;
    this.app.sound?.playSafe('click');

    const root = document.getElementById('duel-root').getBoundingClientRect();
    const r = el.getBoundingClientRect();
    const mw = 200;
    let left = r.left - root.left + r.width / 2 - mw / 2;
    left = Math.max(8, Math.min(left, root.width - mw - 8));
    let top = r.top - root.top - menu.offsetHeight - 8;
    if (top < 8) top = r.bottom - root.top + 8;
    menu.style.left = `${left}px`;
    menu.style.top = `${top}px`;
    document.querySelectorAll('.dc.selected').forEach((n) => n.classList.remove('selected'));
    el.classList.add('selected');
  }

  closeMenu() {
    const menu = document.getElementById('dl-menu');
    if (menu) menu.hidden = true;
    document.querySelectorAll('.dc.selected').forEach((n) => n.classList.remove('selected'));
  }

  runMenuAction(act, iid) {
    const card = this.cardByIid(iid);
    const zone = this.menuZone;
    this.closeMenu();
    if (!card) return;
    const id = card.instanceId;
    switch (act) {
      case 'info':
        this.showCardInfo(card);
        break;
      case 'summon': {
        const need = card.level >= 7 ? 2 : card.level >= 5 ? 1 : 0;
        if (need) this.startTribute(card, need);
        else if (zone) this.send({ type: A.SUMMON, summon: { cardInstanceId: id, zoneIndex: zone.index } });
        else this.startPlacement(card, 'summon');
        break;
      }
      case 'set':
        if (card.isField) this.send({ type: A.SET, set: { cardInstanceId: id, zoneIndex: 0 } });
        else if (zone) this.send({ type: A.SET, set: { cardInstanceId: id, zoneIndex: zone.index } });
        else this.startPlacement(card, 'set');
        break;
      case 'pendulum': {
        // left Pendulum Zone first, right when the left one is taken
        const zoneIndex = this.me.field.spellTrapZones[0] === null ? 0 : 4;
        this.send({ type: A.PENDULUM_SET, pendulumSet: { cardInstanceId: id, zoneIndex } });
        break;
      }
      case 'pendulumSummon':
        this.pendulumSummon();
        break;
      case 'activate':
        this.send({ type: A.ACTIVATE, activate: { cardInstanceId: id } });
        break;
      case 'flip':
        this.send({ type: A.FLIP_SUMMON, flipSummon: { cardInstanceId: id } });
        break;
      case 'position':
        this.send({ type: A.CHANGE_POSITION, changePos: { cardInstanceId: id, toDefense: !card.inDefense } });
        break;
      case 'attack':
        this.startAttack(card);
        break;
      case 'direct':
        this.sendAttack(id, 0);
        this.cancelMode();
        break;
      default:
    }
  }

  firstFree(row) {
    const zones = row === 'mon' ? this.me.field.monsterZones : this.me.field.spellTrapZones;
    const i = zones.findIndex((z) => !z);
    return i < 0 ? 0 : i;
  }

  // ---- zone placement (menu fallback when no zone was given) -----------------

  startPlacement(card, kind) {
    const row = card.isMonster ? 'mon' : 'st';
    const free = (row === 'mon' ? this.me.field.monsterZones : this.me.field.spellTrapZones).map((z, i) => (z ? -1 : i)).filter((i) => i >= 0);
    if (free.length <= 1) { // nothing to choose
      this.sendPlacement(card, kind, free[0] ?? 0);
      return;
    }
    this.mode = 'place';
    this.pending = { card, kind, row };
    this.setHint(this.t('duel.chooseZone', { card: this.ln(card) }), true);
    this.refreshHighlights();
  }

  placeAt(zoneEl) {
    if (this.mode !== 'place') return;
    const { card, kind, row } = this.pending;
    let index = this.firstFree(row);
    if (zoneEl) {
      if (zoneEl.dataset.side !== 'me' || (zoneEl.dataset.row !== row && !(row === 'st' && zoneEl.dataset.row === 'field' && card.isField)) || zoneEl.classList.contains('occupied')) return;
      index = Number(zoneEl.dataset.index);
    }
    this.cancelMode();
    this.sendPlacement(card, kind, index);
  }

  sendPlacement(card, kind, zoneIndex) {
    if (kind === 'summon') this.send({ type: A.SUMMON, summon: { cardInstanceId: card.instanceId, zoneIndex } });
    else this.send({ type: A.SET, set: { cardInstanceId: card.instanceId, zoneIndex } });
  }

  // ---- tribute summon ---------------------------------------------------------

  startTribute(card, need) {
    this.mode = 'tribute';
    this.pending = { card, need, picked: [] };
    this.setHint(this.t('duel.selectTribute', { n: need, card: this.ln(card) }), true);
    this.refreshHighlights();
  }

  toggleTribute(card) {
    const p = this.pending;
    const i = p.picked.indexOf(card.instanceId);
    if (i >= 0) p.picked.splice(i, 1); else if (p.picked.length < p.need) p.picked.push(card.instanceId);
    this.setHint(this.t('duel.tributeProgress', { n: p.picked.length, m: p.need, card: this.ln(p.card) }), true);
    this.refreshHighlights();
    if (p.picked.length === p.need) {
      const zone = this.me.field.monsterZones.findIndex((z) => z && p.picked.includes(z.instanceId));
      this.send({ type: A.SUMMON, summon: { cardInstanceId: p.card.instanceId, zoneIndex: Math.max(0, zone), tributeIds: p.picked } });
      this.cancelMode();
    }
  }

  // ---- attacking --------------------------------------------------------------

  startAttack(card) {
    const oppHas = [...this.opp.field.monsterZones, ...(this.opp.field.extraMonsterZones || [])].some(Boolean);
    this.mode = 'attack';
    this.pending = { attacker: card };
    if (!oppHas) {
      // no blockers: attack directly right away
      this.sendAttack(card.instanceId, 0);
      this.cancelMode();
      return;
    }
    this.setHint(this.t('duel.chooseTarget', { card: this.ln(card) }), true);
    this.refreshHighlights();
  }

  // in Main Phase: ask for Battle first, the attack goes out when that state arrives
  sendAttack(attackerId, targetId) {
    const attack = { type: A.ATTACK, attack: { attackerId, targetId } };
    if (this.phase !== PHASE.MAIN_1) return this.send(attack);
    this.queuedAttack = attack;
    this.send({ type: A.END_PHASE, endPhase: {} });
  }

  attack(attacker, target) {
    this.sendAttack(attacker.instanceId, target.instanceId);
    this.cancelMode();
  }

  // attack arrow (drawn while choosing a target)
  updateArrow(x2, y2) {
    const svg = document.getElementById('dl-arrow');
    if (!svg || this.mode !== 'attack') return;
    const el = document.querySelector(`#dl-board .dc[data-iid="${this.pending.attacker.instanceId}"]`);
    if (!el) return;
    const root = document.getElementById('duel-root').getBoundingClientRect();
    const a = this.rectOf(el);
    const x1 = a.cx - root.left, y1 = a.cy - root.top;
    svg.hidden = false;
    // slightly curved path
    const mx = (x1 + (x2 - root.left)) / 2, my = Math.min(y1, y2 - root.top) - 40;
    svg.querySelector('#dl-arrow-path').setAttribute('d', `M${x1},${y1} Q${mx},${my} ${x2 - root.left},${y2 - root.top}`);
  }

  cancelMode() {
    this.mode = null;
    this.pending = null;
    const svg = document.getElementById('dl-arrow');
    if (svg) svg.hidden = true;
    this.setHint('');
    this.refreshHighlights();
  }

  setHint(text, cancellable = false) {
    const h = document.getElementById('dl-hint');
    if (!h) return;
    h.hidden = !text;
    h.innerHTML = text ? `<span>${this.esc(text)}</span>${cancellable ? ` <button type="button" id="btn-cancel-mode" class="dl-btn dl-btn-ghost"><i class="fa-solid fa-xmark"></i> ${this.t('duel.cancel')}</button>` : ''}` : '';
  }

  refreshHighlights() {
    document.querySelectorAll('.dc.can, .dc.picked, .dl-zone.target-zone').forEach((n) => n.classList.remove('can', 'picked', 'target-zone'));
    if (!this.duelState || !this.prefs.hints) return;
    if (this.mode === 'tribute' || this.mode === 'materials') {
      [...this.me.field.monsterZones, ...(this.me.field.extraMonsterZones || [])].filter(Boolean).forEach((c) => {
        const el = document.querySelector(`.dc[data-iid="${c.instanceId}"]`);
        if (this.mode === 'materials' && !c.faceUp) return;
        el?.classList.add(this.pending.picked.includes(c.instanceId) ? 'picked' : 'can');
      });
    } else if (this.mode === 'attack') {
      [...this.opp.field.monsterZones, ...(this.opp.field.extraMonsterZones || [])].filter(Boolean).forEach((c) => document.querySelector(`.dc[data-iid="${c.instanceId}"]`)?.classList.add('can'));
    } else if (this.mode === 'place') {
      document.querySelectorAll(`.dl-zone[data-side="me"][data-row="${this.pending.row}"]:not(.occupied)`).forEach((z) => z.classList.add('target-zone'));
    } else if (this.myTurn && (this.phase === PHASE.MAIN_1 || this.phase === PHASE.BATTLE) && this.duelState.canBattle) {
      [...this.me.field.monsterZones, ...(this.me.field.extraMonsterZones || [])].filter((c) => c && c.faceUp && !c.inDefense && !c.hasAttacked)
        .forEach((c) => document.querySelector(`.dc[data-iid="${c.instanceId}"]`)?.classList.add('can'));
    }
  }

  // ------------------------------------------------------------------
  // Hover zoom (desktop only) — a light preview near the cursor
  // ------------------------------------------------------------------

  onHover(e) {
    const el = e.target.closest('.dc[data-iid]');
    if (!el || el.closest('#dl-prompt') || this.drag) return;
    const card = this.cardByIid(el.dataset.iid);
    if (!card) return;
    clearTimeout(this._zoomT);
    if (this.prefs.speed === 'instant') return; // no popups in instant mode
    this._zoomT = setTimeout(() => this.showZoom(card, el), 260);
  }

  onHoverOut() { clearTimeout(this._zoomT); this.hideZoom(); }

  hideZoom() { const z = document.getElementById('dl-zoom'); if (z) z.hidden = true; }

  showZoom(card, el) {
    const z = document.getElementById('dl-zoom');
    if (!z || !card.name || card.name === '???' || (card.faceDown && el.dataset.side === 'opp')) return;
    if (window.matchMedia?.('(hover: none)').matches) return;
    z.innerHTML = `${this.face(card, true)}<div class="dl-zoom-name">${this.esc(this.ln(card))}${card.isMonster ? `<small>ATK ${card.atk} / DEF ${card.def}</small>` : ''}</div>`;
    z.hidden = false;
    const root = document.getElementById('duel-root').getBoundingClientRect();
    const r = el.getBoundingClientRect();
    const cwPx = parseFloat(getComputedStyle(document.getElementById('dl-board')).getPropertyValue('--cw')) || 96;
    const w = Math.round(Math.min(320, Math.max(210, cwPx * 1.55)));   // preview scales with the cards
    z.style.width = `${w}px`;
    let left = r.right - root.left + 10;
    if (left + w > root.width - 8) left = r.left - root.left - w - 10;
    z.style.left = `${Math.max(8, left)}px`;
    z.style.top = `${Math.max(8, Math.min(r.top - root.top - 40, root.height - w * 1.65))}px`;
  }

  // ------------------------------------------------------------------
  // Drag & drop from the hand onto a free zone
  // ------------------------------------------------------------------

  onPointerDown(e) {
    const el = e.target.closest('#my-hand .dc[data-iid]');
    if (!el || e.button > 0 || !this.myTurn || this.pumping || this.mode || this.promptId) return;
    const card = this.cardByIid(el.dataset.iid);
    if (!card) return;
    this.dragStart = { x: e.clientX, y: e.clientY, el, card };
  }

  onPointerMove(e) {
    if (this.mode === 'attack') this.updateArrow(e.clientX, e.clientY);
    if (this.dragStart && !this.drag) {
      if (Math.hypot(e.clientX - this.dragStart.x, e.clientY - this.dragStart.y) < 10) return;
      this.beginDrag(e);
    }
    if (this.drag) {
      this.drag.ghost.style.transform = `translate(${e.clientX - this.drag.ox}px, ${e.clientY - this.drag.oy}px) rotate(4deg) scale(1.08)`;
      const z = this.dropZoneAt(e.clientX, e.clientY);
      document.querySelectorAll('.dl-zone.drop-hover').forEach((n) => n.classList.remove('drop-hover'));
      z?.classList.add('drop-hover');
    }
  }

  beginDrag(e) {
    const { el, card } = this.dragStart;
    const r = el.getBoundingClientRect();
    const ghost = el.cloneNode(true);
    Object.assign(ghost.style, { position: 'fixed', left: `${r.left}px`, top: `${r.top}px`, width: `${r.width}px`, height: `${r.height}px`, margin: 0, zIndex: 120, pointerEvents: 'none', transition: 'none' });
    ghost.classList.add('dl-drag');
    document.getElementById('duel-root').appendChild(ghost);
    el.style.opacity = 0.25;
    this.drag = { ghost, el, card, ox: e.clientX, oy: e.clientY };
    this.closeMenu();
    this.hideZoom();
    // highlight where this card can go
    const row = card.isMonster ? 'mon' : (card.isField ? 'field' : 'st');
    document.querySelectorAll(`.dl-zone[data-side="me"][data-row="${row}"]:not(.occupied)`).forEach((z) => z.classList.add('target-zone'));
    this.app.sound?.playSafe('hover');
  }

  dropZoneAt(x, y) {
    if (!this.drag) return null;
    const z = document.elementsFromPoint(x, y).find((n) => n.classList?.contains('dl-zone'));
    const row = this.drag.card.isMonster ? 'mon' : (this.drag.card.isField ? 'field' : 'st');
    return z && z.dataset.side === 'me' && z.dataset.row === row && !z.classList.contains('occupied') ? z : null;
  }

  onPointerUp(e) {
    if (this.drag) {
      const { ghost, el, card } = this.drag;
      const zone = this.dropZoneAt(e.clientX, e.clientY);
      ghost.remove();
      el.style.opacity = '';
      document.querySelectorAll('.dl-zone.target-zone, .dl-zone.drop-hover').forEach((n) => n.classList.remove('target-zone', 'drop-hover'));
      this.drag = null;
      this.dragStart = null;
      this._justDragged = true;
      setTimeout(() => { this._justDragged = false; }, 60);
      // a trap can only be set, so dropping it is enough
      if (zone && card.isTrap && this.inMain) this.send({ type: A.SET, set: { cardInstanceId: card.instanceId, zoneIndex: Number(zone.dataset.index) } });
      else if (zone) this.openMenu(card, zone, { index: Number(zone.dataset.index), row: zone.dataset.row });
      this.refreshHighlights();
      return;
    }
    this.dragStart = null;
  }

  // ------------------------------------------------------------------
  // Duel settings (effects / speed / sfx / hints)
  // ------------------------------------------------------------------

  toggleSettings() {
    const box = document.getElementById('dl-settings');
    if (!box.hidden) return this.closeSettings();
    const seg = (key, opts) => `<div class="dl-seg">${opts.map(([v, l]) => `<button type="button" data-pref="${key}" data-val="${v}" class="${String(this.prefs[key]) === String(v) ? 'on' : ''}">${l}</button>`).join('')}</div>`;
    box.innerHTML = `
      <div class="dl-set-row"><span><i class="fa-solid fa-wand-magic-sparkles"></i> ${this.t('duel.setEffects')}</span>${seg('fx', [['high', this.t('duel.setHigh')], ['low', this.t('duel.setLow')], ['off', this.t('duel.setOff')]])}</div>
      <div class="dl-set-row"><span><i class="fa-solid fa-gauge-high"></i> ${this.t('duel.setSpeed')}</span>${seg('speed', [['normal', this.t('duel.setNormal')], ['fast', this.t('duel.setFast')], ['instant', this.t('duel.setInstant')]])}</div>
      <div class="dl-set-row"><span><i class="fa-solid fa-volume-high"></i> ${this.t('duel.setSfx')}</span>${seg('sfx', [['true', this.t('duel.setOn')], ['false', this.t('duel.setOff')]])}</div>
      <div class="dl-set-row"><span><i class="fa-solid fa-lightbulb"></i> ${this.t('duel.setHints')}</span>${seg('hints', [['true', this.t('duel.setOn')], ['false', this.t('duel.setOff')]])}</div>
      <div class="dl-set-keys"><b>${this.t('duel.keySpace')}</b> ${this.t('duel.keyNext')} · <b>E</b> ${this.t('duel.keyEnd')} · <b>Esc</b> ${this.t('duel.keyCancel')} · ${this.t('duel.keyDrag')}</div>`;
    box.hidden = false;
  }

  closeSettings() { const b = document.getElementById('dl-settings'); if (b) b.hidden = true; }

  setPref(key, raw) {
    const val = raw === 'true' ? true : raw === 'false' ? false : raw;
    this.prefs[key] = val;
    this.savePrefs();
    if (key === 'fx') this.initFX();
    else if (key === 'sfx' && this.app.sound) this.app.sound.enabled = val;
    else if (key === 'hints') this.refreshHighlights();
    this.closeSettings();
    this.toggleSettings(); // re-render with the new selection
  }

  // ------------------------------------------------------------------
  // Turn control
  // ------------------------------------------------------------------

  send(action) {
    this.app.ws.sendPlayerAction(action);
  }

  nextPhase() {
    if (!this.myTurn) return;
    this.cancelMode();
    this.send({ type: A.END_PHASE, endPhase: {} });
  }

  endTurn() {
    if (!this.myTurn) return;
    this.cancelMode();
    const steps = Math.max(1, 6 - this.phase);
    for (let i = 0; i < steps; i++) setTimeout(() => this.send({ type: A.END_PHASE, endPhase: {} }), i * 90);
  }

  // ---- piles & modals ---------------------------------------------------------

  openPile(side, kind) {
    if (!this.duelState) return;
    const p = side === 'me' ? this.me : this.opp;
    const titles = { gy: ['fa-skull', 'duel.graveyard'], banished: ['fa-ban', 'duel.banished'], extra: ['fa-gem', 'duel.extraDeckPile'], deck: ['fa-layer-group', 'duel.deckZone'] };
    const [icon, titleKey] = titles[kind];
    const title = this.t(titleKey);
    let cards = [];
    let note = '';
    if (kind === 'gy') cards = [...p.graveyard].reverse();
    else if (kind === 'banished') cards = p.banished;
    else if (kind === 'extra') {
      if (p.isYou) cards = p.extraCards; else note = this.t('duel.cardsHidden', { n: p.extraDeck?.count || 0 });
    } else note = this.t('duel.cardsRemaining', { n: p.deck?.count || 0 });

    const body = cards.length
      ? `<div class="dl-grid">${cards.map((c) => `<div class="dl-grid-item" data-wrap></div>`).join('')}</div>`
      : `<p class="dl-empty">${note || this.t('duel.empty')}</p>`;
    this.modal(`<div class="dl-modal-card"><div class="dl-modal-head"><h3><i class="fa-solid ${icon}"></i> ${title} <small>${side === 'me' ? this.t('duel.you') : this.t('duel.opponent')} · ${p.isYou || kind !== 'extra' ? cards.length || '' : ''}</small></h3><button class="dl-icon-btn" data-close><i class="fa-solid fa-xmark"></i></button></div>${body}</div>`);
    const wraps = document.querySelectorAll('#dl-modal [data-wrap]');
    cards.forEach((c, i) => wraps[i]?.appendChild(this.cardEl({ ...c, faceDown: false }, { side })));
    // own Extra Deck: offer Xyz / Synchro / Link Summons when the materials are on the field
    if (kind === 'extra' && side === 'me' && this.myTurn && this.inMain) {
      cards.forEach((c, i) => {
        const kindOf = this.extraSummonKind(c);
        if (!kindOf) return;
        const ok = this.canStartExtraSummon(c, kindOf);
        const btn = document.createElement('button');
        btn.type = 'button';
        btn.className = 'dl-extra-btn';
        btn.disabled = !ok;
        btn.innerHTML = `<i class="fa-solid fa-gem"></i> ${this.t(`duel.act${kindOf === 'xyz' ? 'Xyz' : kindOf === 'synchro' ? 'Synchro' : 'Link'}Summon`)}`;
        btn.title = ok ? '' : this.t('duel.whyMaterials', { n: this.extraNeed(c, kindOf) });
        btn.onclick = (e) => { e.stopPropagation(); this.closeModal(); this.startMaterials(c, kindOf); };
        wraps[i]?.appendChild(btn);
      });
    }
  }

  // ---- Extra Deck summons (Xyz / Synchro / Link) --------------------------------

  extraSummonKind(card) {
    const t = String(card.type || '').toLowerCase();
    if (/xyz/.test(t)) return 'xyz';
    if (/synchro/.test(t)) return 'synchro';
    if (/link/.test(t)) return 'link';
    return null;
  }

  myFaceUpMonsters() {
    return [...this.me.field.monsterZones, ...(this.me.field.extraMonsterZones || [])].filter((c) => c && c.faceUp && c.isMonster);
  }

  extraNeed(card, kind) {
    return kind === 'link' ? (card.linkRating || 2) : 2;
  }

  // the smallest valid material combination for this card exists on the field?
  canStartExtraSummon(card, kind) {
    const mons = this.myFaceUpMonsters();
    const free = this.me.field.monsterZones.some((z) => !z) || this.me.field.extraMonsterZones?.some((z) => !z);
    if (!free) return false;
    if (kind === 'xyz') return mons.filter((m) => m.level === card.level).length >= 2;
    if (kind === 'link') return mons.length >= this.extraNeed(card, kind);
    if (kind === 'synchro') {
      const tuners = mons.filter((m) => m.isTuner), others = mons.filter((m) => !m.isTuner);
      return tuners.some((t) => others.some((o) => t.level + o.level === card.level) || (others.length >= 2 && others.reduce((a, o) => a + o.level, 0) + t.level === card.level));
    }
    return false;
  }

  startMaterials(card, kind) {
    this.mode = 'materials';
    this.pending = { card, kind, picked: [] };
    this.setHint(this.t('duel.selectMaterials', { card: this.ln(card), n: this.extraNeed(card, kind) }), true);
    this.refreshHighlights();
  }

  // is the current selection a legal material set for the pending Extra Deck monster?
  materialsValid(p) {
    const mons = p.picked.map((id) => this.cardByIid(id)).filter(Boolean);
    if (!mons.length) return false;
    if (p.kind === 'xyz') return mons.length === 2 && mons.every((m) => m.level === p.card.level);
    if (p.kind === 'link') return mons.length === this.extraNeed(p.card, 'link');
    if (p.kind === 'synchro') return mons.length >= 2 && mons.filter((m) => m.isTuner).length === 1 && mons.reduce((a, m) => a + m.level, 0) === p.card.level;
    return false;
  }

  toggleMaterial(card) {
    const p = this.pending;
    const i = p.picked.indexOf(card.instanceId);
    if (i >= 0) p.picked.splice(i, 1); else p.picked.push(card.instanceId);
    if (this.materialsValid(p)) {
      const zone = this.me.field.monsterZones.findIndex((z) => !z);
      const payload = { cardInstanceId: p.card.instanceId, materialIds: p.picked, zoneIndex: Math.max(0, zone) };
      this.send(p.kind === 'xyz' ? { type: A.XYZ_SUMMON, xyzSummon: payload } : p.kind === 'synchro' ? { type: A.SYNCHRO_SUMMON, synchroSummon: payload } : { type: A.LINK_SUMMON, linkSummon: payload });
      this.cancelMode();
      return;
    }
    this.setHint(this.t('duel.materialsProgress', { n: p.picked.length, m: this.extraNeed(p.card, p.kind), card: this.ln(p.card) }), true);
    this.refreshHighlights();
  }

  // ---- Pendulum --------------------------------------------------------------------

  pendulumScales() {
    const [l, r] = [this.me.field.spellTrapZones[0], this.me.field.spellTrapZones[4]];
    return l && r && l.isPendulum && r.isPendulum ? [Math.min(l.pendulumScale, r.pendulumScale), Math.max(l.pendulumScale, r.pendulumScale)] : null;
  }

  pendulumSummon() {
    const scales = this.pendulumScales();
    if (!scales) return;
    const free = this.me.field.monsterZones.map((z, i) => (z ? -1 : i)).filter((i) => i >= 0);
    const cards = this.me.hand.filter((c) => c.isMonster && c.isPendulum && c.level > scales[0] && c.level < scales[1]).slice(0, free.length);
    if (!cards.length) return this.app.ui.showToast('info', this.t('duel.whyNoPendulum'));
    this.send({ type: A.PENDULUM_SUMMON, pendulumSummon: { cardInstanceIds: cards.map((c) => c.instanceId), zoneIndices: free.slice(0, cards.length) } });
  }

  modal(html) {
    const m = document.getElementById('dl-modal');
    m.innerHTML = html;
    m.hidden = false;
    m.onclick = (e) => { if (e.target === m) this.closeModal(); };
  }

  closeModal() {
    const m = document.getElementById('dl-modal');
    if (m) { m.hidden = true; m.innerHTML = ''; }
  }

  confirmSurrender() {
    if (!this.duelState || this.duelState.ended) return;
    this.modal(`<div class="dl-modal-card dl-confirm"><h3><i class="fa-solid fa-flag"></i> ${this.t('duel.surrenderTitle')}</h3><p>${this.t('duel.surrenderMsg')}</p>
      <div class="dl-confirm-actions"><button class="dl-btn" data-close>${this.t('duel.keepPlaying')}</button><button class="dl-btn dl-btn-danger" id="confirm-surrender">${this.t('duel.surrender')}</button></div></div>`);
    document.getElementById('confirm-surrender').onclick = () => { this.closeModal(); this.app.ws.sendSurrender(); };
  }

  showEnd() {
    const s = this.duelState;
    if (!s) return;
    const won = s.winnerId && s.winnerId === s.player.userId;
    this.app.sound?.playSafe(won ? 'victory' : 'defeat');
    this.app.sound?.playMusic(won ? 'victory' : 'defeat');
    this.modal(`
      <div class="dl-modal-card dl-end ${won ? 'win' : 'lose'}">
        <i class="fa-solid ${won ? 'fa-trophy' : 'fa-skull-crossbones'} dl-end-icon"></i>
        <h2>${won ? this.t('duel.victory') : this.t('duel.defeat')}</h2>
        <p>${won ? this.t('duel.victoryMsg') : this.t('duel.defeatMsg')}</p>
        ${s.coinsAwarded && won ? `<div class="dl-reward"><i class="fa-solid fa-coins"></i> ${this.t('duel.reward', { n: s.coinsAwarded })}</div>` : ''}
        <div class="dl-confirm-actions"><button class="dl-btn dl-btn-primary" id="end-lobby"><i class="fa-solid fa-house"></i> ${this.t('duel.backLobby')}</button></div>
      </div>`);
    document.getElementById('dl-modal').onclick = null; // can't dismiss by clicking outside
    document.getElementById('end-lobby').onclick = () => { this.hide(); this.clearLiveDuel(); this.app.sound?.playMusic('lobby'); this.app.router.navigate('#lobby'); };
  }

  // ------------------------------------------------------------------
  // Replay (event timeline from the saved duel log)
  // ------------------------------------------------------------------

  async showReplay(duelId) {
    this.isReplay = true;
    document.getElementById('main-content').innerHTML = `
      <div class="replay-page">
        <div class="page-header"><h1 class="page-title"><i class="fa-solid fa-clock-rotate-left"></i> ${this.t('history.replayTitle')}</h1></div>
        <div class="replay-controls">
          <button class="btn btn-secondary" id="replay-prev"><i class="fa-solid fa-backward-step"></i></button>
          <button class="btn btn-primary" id="replay-play"><i class="fa-solid fa-play"></i> Play</button>
          <button class="btn btn-secondary" id="replay-next"><i class="fa-solid fa-forward-step"></i></button>
          <div class="replay-slider-container"><input type="range" id="replay-slider" min="0" max="0" value="0"></div>
          <span id="replay-turn">0 / 0</span>
        </div>
        <div class="replay-log" id="replay-log"><p class="dl-empty">Loading…</p></div>
      </div>`;
    try {
      const result = await this.app.api.getReplay(duelId);
      this.replay = { logs: result.logs || [], index: 0, timer: null };
      this.renderReplay();
    } catch (error) {
      this.app.ui.showToast('error', error.message || this.app.i18n.t('ui.replayFailed'));
    }
    const r = () => this.replay;
    document.getElementById('replay-prev').onclick = () => this.seekReplay((r()?.index || 0) - 1);
    document.getElementById('replay-next').onclick = () => this.seekReplay((r()?.index || 0) + 1);
    document.getElementById('replay-slider').oninput = (e) => this.seekReplay(Number(e.target.value));
    document.getElementById('replay-play').onclick = () => this.toggleReplay();
  }

  renderReplay() {
    const r = this.replay;
    if (!r) return;
    const slider = document.getElementById('replay-slider');
    slider.max = Math.max(0, r.logs.length);
    slider.value = r.index;
    document.getElementById('replay-turn').textContent = `${r.index} / ${r.logs.length}`;
    const log = document.getElementById('replay-log');
    log.innerHTML = r.logs.length ? r.logs.slice(0, r.index).map((l) => {
      let d = {}; try { d = JSON.parse(l.action_data || '{}'); } catch (e) { /* ignore */ }
      return `<div class="dl-log-row"><i class="fa-solid fa-circle"></i><span>${this.t('duel.turnN', { n: l.turn })} · <b>${this.esc(d.player || '')}</b> ${this.esc(d.details ? this.localizeLogText(d.details) : l.action_type)}</span></div>`;
    }).join('') : '<p class="dl-empty">No recorded events for this duel.</p>';
    log.scrollTop = log.scrollHeight;
  }

  seekReplay(i) {
    if (!this.replay) return;
    this.replay.index = Math.max(0, Math.min(this.replay.logs.length, i));
    this.renderReplay();
  }

  toggleReplay() {
    const r = this.replay;
    if (!r) return;
    if (r.timer) { clearInterval(r.timer); r.timer = null; return; }
    r.timer = setInterval(() => {
      if (r.index >= r.logs.length) { clearInterval(r.timer); r.timer = null; return; }
      this.seekReplay(r.index + 1);
    }, 800);
  }

  esc(text) {
    const d = document.createElement('div');
    d.textContent = text ?? '';
    return d.innerHTML.replace(/"/g, '&quot;');
  }
}

window.Duel = Duel;

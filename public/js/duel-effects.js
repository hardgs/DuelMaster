// DuelEffects — lightweight 2D DOM/CSS effects for the duel board.
// No WebGL, no canvas, no animation loop: every effect is a short CSS animation on a
// small reusable element and is removed on animationend (with a timeout fallback).
class DuelEffects {
  constructor(root, quality = 'high') {
    this.root = root || null;
    this.quality = quality;
    this.ok = !!root && quality !== 'off';
    this.reduced = typeof matchMedia === 'function' && matchMedia('(prefers-reduced-motion: reduce)').matches;
    this.layer = null;
    if (this.ok) this.mount();
  }

  static init(root, quality) { return new DuelEffects(root, quality); }

  static none() {
    const noop = () => {};
    return new Proxy({ ok: false, quality: 'off' }, { get: (t, k) => (k in t ? t[k] : noop) });
  }

  mount() {
    if (!this.root) return;
    this.layer = document.createElement('div');
    this.layer.className = 'dfx-layer';
    this.layer.setAttribute('aria-hidden', 'true');
    this.root.appendChild(this.layer);
  }

  dispose() {
    this.layer?.remove();
    this.layer = null;
    this.root?.querySelectorAll('.dfx-temp').forEach((n) => n.remove());
    for (const k of ['_mood', '_banner']) {
      const el = k === '_banner' ? document.getElementById('duel-root') : this.root;
      el?.classList.remove(k === '_mood' ? 'dfx-turn-me' : 'dfx-turn-opp');
    }
    this.ok = false;
  }

  // ---- helpers -------------------------------------------------------------
  hex(value) {
    if (typeof value === 'number') return `#${value.toString(16).padStart(6, '0')}`;
    return value || '#4ad4ff';
  }

  rectOf(el) {
    const r = el?.getBoundingClientRect?.();
    return r && r.width ? { cx: r.left + r.width / 2, cy: r.top + r.height / 2, w: r.width, h: r.height } : null;
  }

  // adds a reusable one-shot effect to the layer; it cleans itself up
  spawn(className, x, y, life = 700, html = '') {
    if (!this.ok || !this.layer || this.reduced) return null;
    const el = document.createElement('span');
    el.className = `dfx-temp ${className}`;
    el.style.left = `${x}px`;
    el.style.top = `${y}px`;
    if (html) el.innerHTML = html;
    this.layer.appendChild(el);
    const kill = () => { clearTimeout(t); el.remove(); };
    const t = setTimeout(kill, life);
    el.addEventListener('animationend', (e) => { if (e.target === el) kill(); }, { once: true });
    return el;
  }

  // runs a class animation on an existing node and removes the class afterwards
  pulse(el, className, ms = 600) {
    if (!this.ok || !el || this.reduced) return;
    const names = className.split(/\s+/).filter(Boolean);
    names.forEach((name) => el.classList.remove(name));
    void el.offsetWidth;
    names.forEach((name) => el.classList.add(name));
    const key = `_dfx_${names.join('_')}`;
    clearTimeout(el[key]);
    el[key] = setTimeout(() => names.forEach((name) => el.classList.remove(name)), ms);
  }

  local(point) {
    const rootRect = this.root?.getBoundingClientRect();
    const x = point?.cx ?? point?.x ?? 0;
    const y = point?.cy ?? point?.y ?? 0;
    return { x: x - (rootRect?.left || 0), y: y - (rootRect?.top || 0) };
  }

  // ---- draw / summon / set / flip -----------------------------------------
  draw(from, el) {
    if (!this.ok || !from) return;
    const target = this.rectOf(el);
    if (!target) return;
    const a = this.local({ x: from.x, y: from.y });
    const dx = a.x - target.cx, dy = a.y - target.cy;
    const ghost = this.spawn('dfx-draw', target.cx, target.cy, 520);
    if (ghost) {
      ghost.style.setProperty('--dx', `${dx}px`);
      ghost.style.setProperty('--dy', `${dy}px`);
      const back = document.createElement('img');
      back.src = '/assets/cards/back.png?v=2';
      back.alt = '';
      ghost.appendChild(back);
    }
    this.pulse(el, 'dfx-drawn', 480);
  }

  summon(el, special = false) {
    this.pulse(el, special ? 'dfx-special-summon' : 'dfx-summon', special ? 900 : 560);
    const r = this.rectOf(el);
    if (!r) return;
    const l = this.local(r);
    this.spawn(special ? 'dfx-ring dfx-ring-special' : 'dfx-ring', l.x, l.y, 760);
    if (special) this.spawn('dfx-flare', l.x, l.y, 850);
  }

  set(el) {
    this.pulse(el, 'dfx-set', 520);
    const r = this.rectOf(el);
    if (!r) return;
    const l = this.local(r);
    this.spawn('dfx-ring dfx-ring-set', l.x, l.y, 560);
  }

  flip(el) {
    this.pulse(el, 'dfx-flip', 620);
    const r = this.rectOf(el);
    if (!r) return;
    const l = this.local(r);
    this.spawn('dfx-ring dfx-ring-flip', l.x, l.y, 620);
  }

  // ---- attacks / damage ----------------------------------------------------
  attack(atkEl, targetEl) {
    if (!this.ok) return;
    const a = this.rectOf(atkEl), t = this.rectOf(targetEl);
    if (!a || !t) return;
    this.pulse(atkEl, 'dfx-attacker', 480);
    const la = this.local(a), lt = this.local(t);
    const angle = Math.atan2(t.cy - a.cy, t.cx - a.cx) * 180 / Math.PI;
    const dist = Math.hypot(t.cx - a.cx, t.cy - a.cy);
    const slash = this.spawn('dfx-slash', la.x, la.y, 520);
    if (slash) {
      slash.style.setProperty('--ang', `${angle}deg`);
      slash.style.setProperty('--len', `${Math.max(80, dist)}px`);
    }
    this.spawn('dfx-impact', lt.x, lt.y, 520);
  }

  hit(targetEl, big = false) {
    if (!this.ok || !targetEl) return;
    this.pulse(targetEl, big ? 'dfx-hit dfx-hit-big' : 'dfx-hit', big ? 560 : 400);
    const r = this.rectOf(targetEl);
    if (!r) return;
    const l = this.local(r);
    this.spawn(big ? 'dfx-sparks dfx-sparks-big' : 'dfx-sparks', l.x, l.y, 520);
    if (big) this.spawn('dfx-flash', innerWidth / 2 - (this.root?.getBoundingClientRect().left || 0), innerHeight / 2 - (this.root?.getBoundingClientRect().top || 0), 480);
  }

  heal(targetEl) {
    if (!this.ok || !targetEl) return;
    this.pulse(targetEl, 'dfx-heal', 720);
    const r = this.rectOf(targetEl);
    if (!r) return;
    const l = this.local(r);
    this.spawn('dfx-heal-ring', l.x, l.y, 720);
  }

  // ---- cards leaving the board --------------------------------------------
  destroy(el) {
    this.pulse(el, 'dfx-destroy', 560);
    const r = this.rectOf(el);
    if (!r) return;
    const l = this.local(r);
    this.spawn('dfx-shatter', l.x, l.y, 620);
  }

  banish(el) {
    this.pulse(el, 'dfx-banish', 680);
    const r = this.rectOf(el);
    if (!r) return;
    const l = this.local(r);
    this.spawn('dfx-portal', l.x, l.y, 700);
  }

  // ---- spells / traps / chains / negation ---------------------------------
  activate(el, color = 0x4ad4ff) {
    if (!this.ok || !el) return;
    const c = this.hex(color);
    el.style.setProperty('--dfx-color', c);
    this.pulse(el, 'dfx-activate', 820);
    const r = this.rectOf(el);
    if (!r) return;
    const l = this.local(r);
    const ring = this.spawn('dfx-ring dfx-ring-activate', l.x, l.y, 760);
    if (ring) ring.style.setProperty('--dfx-color', c);
  }

  chain(el) {
    this.pulse(el, 'dfx-chain', 620);
    const r = this.rectOf(el);
    if (!r) return;
    const l = this.local(r);
    this.spawn('dfx-chain-ring', l.x, l.y, 640);
  }

  negate(el) {
    this.pulse(el, 'dfx-negate', 720);
    const r = this.rectOf(el);
    if (!r) return;
    const l = this.local(r);
    this.spawn('dfx-negate-mark', l.x, l.y, 720, '<i></i><i></i>');
  }

  ring(el, { color = 0x4a8bff, radius = 200, life = 0.8 } = {}) {
    if (!this.ok || !el) return;
    const r = this.rectOf(el);
    if (!r) return;
    const l = this.local(r);
    const ring = this.spawn('dfx-turn-ring', l.x, l.y, Math.max(300, life * 1000));
    if (ring) {
      ring.style.setProperty('--dfx-color', this.hex(color));
      ring.style.setProperty('--r', `${radius}px`);
    }
  }

  setMood(color) {
    if (!this.root) return;
    const warm = typeof color === 'number' && color > 0x800000;
    this.root.classList.toggle('dfx-turn-me', !warm);
    this.root.classList.toggle('dfx-turn-opp', warm);
  }

  victory(el) {
    if (!this.ok || !this.root) return;
    this.root.classList.add('dfx-victory');
    this.pulse(el || document.getElementById('dl-board') || this.root, 'dfx-victory-pulse', 1400);
    clearTimeout(this._victory);
    this._victory = setTimeout(() => this.root?.classList.remove('dfx-victory'), 1600);
  }

  turn() { return this.root; }
}

window.DuelEffects = DuelEffects;

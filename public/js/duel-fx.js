// ============================================
// DuelFX - three.js effects layer for the duel screen.
// An orthographic camera in PIXEL space sits over the board, so effects are placed with DOM coordinates.
// Everything degrades gracefully: without WebGL (or with quality "off") every call is a no-op and the
// DOM/CSS animations of the duel screen still work.
// ============================================

class DuelFX {
  constructor() {
    this.ok = false;
    this.quality = 'high'; // 'high' | 'low' | 'off'
    this.particles = [];
    this.rings = [];
    this.beams = [];
    this.mood = new window.THREE.Color(0x3a4cff);
    this.targetMood = new window.THREE.Color(0x3a4cff);
    this._raf = 0;
    this._last = 0;
  }

  static supported() {
    try {
      const c = document.createElement('canvas');
      return !!(window.THREE && (c.getContext('webgl') || c.getContext('experimental-webgl')));
    } catch (e) { return false; }
  }

  init(host, quality = 'high') {
    this.host = host;
    this.quality = quality;
    if (quality === 'off' || !DuelFX.supported()) return this;
    try {
      const T = window.THREE;
      this.canvas = document.createElement('canvas');
      this.canvas.className = 'dl-fx-canvas';
      host.appendChild(this.canvas);
      this.renderer = new T.WebGLRenderer({ canvas: this.canvas, alpha: true, antialias: false, powerPreference: 'low-power' });
      this.renderer.setClearColor(0x000000, 0);
      this.scene = new T.Scene();
      this.camera = new T.OrthographicCamera(0, 100, 100, 0, -100, 100);
      this.sprite = this.makeSpriteTexture();
      this.buildParticles();
      this.buildBackground();
      this.resize();
      this._onResize = () => this.resize();
      window.addEventListener('resize', this._onResize);
      this.ok = true;
      this.start();
    } catch (err) {
      console.warn('DuelFX disabled:', err.message);
      this.dispose();
    }
    return this;
  }

  setQuality(q) {
    this.quality = q;
    if (q === 'off') { this.dispose(); return; }
    if (!this.ok && this.host) this.init(this.host, q);
  }

  // ---------------------------------------------------------------- setup
  makeSpriteTexture() {
    const T = window.THREE;
    const c = document.createElement('canvas');
    c.width = c.height = 64;
    const g = c.getContext('2d');
    const grad = g.createRadialGradient(32, 32, 0, 32, 32, 32);
    grad.addColorStop(0, 'rgba(255,255,255,1)');
    grad.addColorStop(0.35, 'rgba(255,255,255,.55)');
    grad.addColorStop(1, 'rgba(255,255,255,0)');
    g.fillStyle = grad;
    g.fillRect(0, 0, 64, 64);
    return new T.CanvasTexture(c);
  }

  buildParticles() {
    const T = window.THREE;
    this.max = this.quality === 'low' ? 700 : 2200;
    this.pos = new Float32Array(this.max * 3);
    this.col = new Float32Array(this.max * 4);
    this.size = new Float32Array(this.max);
    const geo = new T.BufferGeometry();
    geo.setAttribute('position', new T.BufferAttribute(this.pos, 3));
    geo.setAttribute('color', new T.BufferAttribute(this.col, 4));
    geo.setAttribute('size', new T.BufferAttribute(this.size, 1));
    const mat = new T.ShaderMaterial({
      uniforms: { map: { value: this.sprite } },
      vertexShader: 'attribute float size; attribute vec4 color; varying vec4 vColor; void main(){ vColor = color; vec4 mv = modelViewMatrix * vec4(position,1.0); gl_PointSize = size; gl_Position = projectionMatrix * mv; }',
      fragmentShader: 'uniform sampler2D map; varying vec4 vColor; void main(){ vec4 t = texture2D(map, gl_PointCoord); gl_FragColor = vec4(vColor.rgb, vColor.a) * t.a; }',
      transparent: true, depthWrite: false, blending: T.AdditiveBlending,
    });
    this.points = new T.Points(geo, mat);
    this.points.frustumCulled = false;
    this.points.renderOrder = 2;
    this.scene.add(this.points);
    this.live = new Array(this.max).fill(null);
    this.cursor = 0;
  }

  // Slow drifting stars + a faint colour wash that follows whose turn it is
  buildBackground() {
    const T = window.THREE;
    const n = this.quality === 'low' ? 40 : 120;
    this.stars = [];
    for (let i = 0; i < n; i++) this.stars.push({ x: Math.random(), y: Math.random(), s: 1 + Math.random() * 2.5, v: 0.002 + Math.random() * 0.006, p: Math.random() * 6.28 });
  }

  resize() {
    if (!this.ok && !this.renderer) return;
    const w = this.host.clientWidth || window.innerWidth;
    const h = this.host.clientHeight || window.innerHeight;
    this.w = w; this.h = h;
    this.renderer.setPixelRatio(Math.min(window.devicePixelRatio || 1, this.quality === 'low' ? 1 : 1.25));
    this.renderer.setSize(w, h, false);
    this.canvas.style.width = `${w}px`;
    this.canvas.style.height = `${h}px`;
    Object.assign(this.camera, { left: 0, right: w, top: h, bottom: 0 });
    this.camera.updateProjectionMatrix();
    this.pxScale = this.renderer.getPixelRatio();
  }

  // ---------------------------------------------------------------- coordinates
  // DOM element (or {x,y}) -> pixel point relative to the host
  at(target) {
    if (target.rel) return { x: target.x, y: target.y, w: 0, h: 0 }; // already host-relative
    const host = this.host.getBoundingClientRect();
    if (target && target.getBoundingClientRect) {
      const r = target.getBoundingClientRect();
      return { x: r.left - host.left + r.width / 2, y: r.top - host.top + r.height / 2, w: r.width, h: r.height };
    }
    return { x: target.x - host.left, y: target.y - host.top, w: 0, h: 0 };
  }

  // ---------------------------------------------------------------- emitters
  color(c) { return new window.THREE.Color(c); }

  spawn(p) {
    const i = this.cursor++ % this.max;
    this.live[i] = p;
  }

  burst(target, { count = 40, color = 0xffd700, speed = 260, life = 0.8, size = 22, gravity = 0, spread = Math.PI * 2, angle = 0, drag = 1.8 } = {}) {
    if (!this.ok) return;
    const { x, y } = this.at(target);
    const n = this.quality === 'low' ? Math.ceil(count / 2.5) : count;
    const c = this.color(color);
    for (let i = 0; i < n; i++) {
      const a = angle + (Math.random() - 0.5) * spread;
      const v = speed * (0.3 + Math.random() * 0.9);
      this.spawn({ x, y, vx: Math.cos(a) * v, vy: Math.sin(a) * v, life: life * (0.6 + Math.random() * 0.6), age: 0, size: size * (0.5 + Math.random()), r: c.r, g: c.g, b: c.b, gravity, drag });
    }
  }

  // expanding shockwave ring
  ring(target, { color = 0xffd700, radius = 120, life = 0.6, width = 6 } = {}) {
    if (!this.ok) return;
    const T = window.THREE;
    const { x, y } = this.at(target);
    const mesh = new T.Mesh(new T.RingGeometry(0.86, 1, 48), new T.MeshBasicMaterial({ color, transparent: true, opacity: 0.9, blending: T.AdditiveBlending, depthWrite: false, side: T.DoubleSide }));
    mesh.position.set(x, this.h - y, 0);
    mesh.scale.set(4, 4, 1);
    this.scene.add(mesh);
    this.rings.push({ mesh, life, age: 0, radius, width });
  }

  // glowing line between two points (attack trail, chain link, beam)
  beam(a, b, { color = 0xffffff, life = 0.35, width = 10 } = {}) {
    if (!this.ok) return;
    const T = window.THREE;
    const p = this.at(a), q = this.at(b);
    const len = Math.hypot(q.x - p.x, q.y - p.y);
    const mesh = new T.Mesh(new T.PlaneGeometry(len, 1), new T.MeshBasicMaterial({ color, transparent: true, opacity: 1, blending: T.AdditiveBlending, depthWrite: false }));
    mesh.position.set((p.x + q.x) / 2, this.h - (p.y + q.y) / 2, 0);
    mesh.rotation.z = Math.atan2(-(q.y - p.y), q.x - p.x);
    mesh.scale.y = width;
    this.scene.add(mesh);
    this.beams.push({ mesh, life, age: 0, width });
    // sparks along the path
    const steps = this.quality === 'low' ? 5 : 14;
    for (let i = 0; i < steps; i++) {
      const t = i / steps;
      this.burst({ x: p.x + (q.x - p.x) * t, y: p.y + (q.y - p.y) * t, rel: true }, { count: 2, color, speed: 60, life: 0.5, size: 14 });
    }
  }

  // ---------------------------------------------------------------- ready-made effects (named by game meaning)
  summon(target, special = false) {
    this.ring(target, { color: special ? 0xb36bff : 0xffd54a, radius: 110, life: 0.55 });
    this.burst(target, { count: 46, color: special ? 0xc08bff : 0xffe28a, speed: 230, life: 0.8, size: 20 });
    this.burst(target, { count: 14, color: 0xffffff, speed: 90, life: 0.5, size: 30 });
  }
  set(target) { this.ring(target, { color: 0x6aa8ff, radius: 70, life: 0.4 }); }
  flip(target) { this.ring(target, { color: 0xffffff, radius: 100, life: 0.4 }); this.burst(target, { count: 24, color: 0xaad4ff, speed: 180, life: 0.6 }); }
  destroy(target) {
    this.ring(target, { color: 0xff5a3a, radius: 150, life: 0.5 });
    this.burst(target, { count: 90, color: 0xff7a3a, speed: 420, life: 0.9, size: 24, gravity: 380 });
    this.burst(target, { count: 30, color: 0xffd27a, speed: 260, life: 0.7, size: 16, gravity: 200 });
  }
  banish(target) {
    this.ring(target, { color: 0xa070ff, radius: 120, life: 0.7 });
    this.burst(target, { count: 60, color: 0xb28cff, speed: 120, life: 1.1, size: 22, gravity: -140 });
  }
  hit(target, big = false) {
    this.ring(target, { color: 0xff3b3b, radius: big ? 180 : 110, life: 0.45 });
    this.burst(target, { count: big ? 80 : 40, color: 0xff4a3a, speed: big ? 480 : 320, life: 0.7, size: 22 });
  }
  heal(target) { this.burst(target, { count: 40, color: 0x57f08a, speed: 120, life: 1.1, size: 20, gravity: -160, spread: Math.PI * 0.8, angle: -Math.PI / 2 }); this.ring(target, { color: 0x57f08a, radius: 90, life: 0.6 }); }
  activate(target, color = 0x4ad4ff) {
    this.ring(target, { color, radius: 160, life: 0.7 });
    this.ring(target, { color: 0xffffff, radius: 100, life: 0.5 });
    this.burst(target, { count: 50, color, speed: 200, life: 0.9, size: 20, gravity: -60 });
  }
  negate(target) { this.ring(target, { color: 0xff3b6b, radius: 130, life: 0.5 }); this.burst(target, { count: 50, color: 0xff3b6b, speed: 300, life: 0.6 }); }
  draw(from, to) { this.beam(from, to, { color: 0x9ad0ff, life: 0.3, width: 5 }); }
  attack(from, to) {
    this.beam(from, to, { color: 0xff9a3a, life: 0.3, width: 14 });
    this.burst(from, { count: 18, color: 0xffb86b, speed: 160, life: 0.5, size: 18 });
  }
  victory(target) {
    const c = this.at(target);
    for (let i = 0; i < 6; i++) setTimeout(() => this.burst({ x: c.x + (Math.random() - 0.5) * 400, y: c.y + (Math.random() - 0.5) * 120, rel: true }, { count: 60, color: [0xffd700, 0xff6bd6, 0x6bd6ff, 0x9bff6b][i % 4], speed: 380, life: 1.4, size: 22, gravity: 260 }), i * 220);
  }
  setMood(hex) { this.targetMood.set(hex); }

  // ---------------------------------------------------------------- loop
  start() {
    if (this._raf) return;
    let slow = 0;
    const tick = (t) => {
      this._raf = requestAnimationFrame(tick);
      if (!this.canvas.isConnected) return; // duel screen left: draw nothing
      const busy = this.rings.length || this.beams.length || this.live?.some(Boolean);
      const gap = t - this._last;
      if (!busy && gap < 32) return; // only ambient stars: 30fps
      slow = busy && gap > 28 ? slow + 1 : Math.max(0, slow - 1);
      if (slow > 45 && this.pxScale > 1) { // weak GPU: lower resolution, keep frame rate
        this.renderer.setPixelRatio(1); this.renderer.setSize(this.w, this.h, false); this.pxScale = 1;
      }
      const dt = Math.min(0.05, (t - this._last) / 1000 || 0.016);
      this._last = t;
      this.update(dt, t / 1000);
      this.renderer.render(this.scene, this.camera);
    };
    this._raf = requestAnimationFrame(tick);
  }

  update(dt, time) {
    const pos = this.pos, col = this.col, size = this.size;
    let i = 0;
    // ambient stars first
    this.mood.lerp(this.targetMood, Math.min(1, dt * 1.5));
    if (this.stars && this.quality !== 'off') {
      for (const s of this.stars) {
        s.y -= s.v * dt * 20; if (s.y < 0) s.y = 1;
        if (i >= this.max) break;
        const tw = 0.35 + 0.35 * Math.sin(time * 1.5 + s.p);
        pos[i * 3] = s.x * this.w; pos[i * 3 + 1] = (1 - s.y) * this.h; pos[i * 3 + 2] = 0;
        col[i * 4] = this.mood.r * 0.6 + 0.4; col[i * 4 + 1] = this.mood.g * 0.6 + 0.4; col[i * 4 + 2] = this.mood.b * 0.6 + 0.4; col[i * 4 + 3] = tw * 0.5;
        size[i] = s.s * this.pxScale * 2;
        i++;
      }
    }
    const base = i;
    for (let k = 0; k < this.live.length && i < this.max; k++) {
      const p = this.live[k];
      if (!p) continue;
      p.age += dt;
      if (p.age >= p.life) { this.live[k] = null; continue; }
      const d = Math.exp(-p.drag * dt);
      p.vx *= d; p.vy = p.vy * d + p.gravity * dt;
      p.x += p.vx * dt; p.y += p.vy * dt;
      const a = 1 - p.age / p.life;
      pos[i * 3] = p.x; pos[i * 3 + 1] = this.h - p.y; pos[i * 3 + 2] = 1;
      col[i * 4] = p.r; col[i * 4 + 1] = p.g; col[i * 4 + 2] = p.b; col[i * 4 + 3] = a;
      size[i] = p.size * a * this.pxScale;
      i++;
    }
    this.points.geometry.setDrawRange(0, i);
    const g = this.points.geometry;
    g.attributes.position.needsUpdate = g.attributes.color.needsUpdate = g.attributes.size.needsUpdate = true;

    for (let r = this.rings.length - 1; r >= 0; r--) {
      const ring = this.rings[r];
      ring.age += dt;
      const k = ring.age / ring.life;
      if (k >= 1) { this.scene.remove(ring.mesh); ring.mesh.geometry.dispose(); ring.mesh.material.dispose(); this.rings.splice(r, 1); continue; }
      const s = 4 + ring.radius * (1 - Math.pow(1 - k, 3));
      ring.mesh.scale.set(s, s, 1);
      ring.mesh.material.opacity = 0.9 * (1 - k);
    }
    for (let b = this.beams.length - 1; b >= 0; b--) {
      const beam = this.beams[b];
      beam.age += dt;
      const k = beam.age / beam.life;
      if (k >= 1) { this.scene.remove(beam.mesh); beam.mesh.geometry.dispose(); beam.mesh.material.dispose(); this.beams.splice(b, 1); continue; }
      beam.mesh.material.opacity = 1 - k;
      beam.mesh.scale.y = beam.width * (1 - k * 0.8);
    }
  }

  dispose() {
    this.ok = false;
    cancelAnimationFrame(this._raf);
    this._raf = 0;
    if (this._onResize) window.removeEventListener('resize', this._onResize);
    try {
      this.points?.geometry.dispose();
      this.points?.material.dispose();
      this.rings.forEach((r) => { r.mesh.geometry.dispose(); r.mesh.material.dispose(); });
      this.beams.forEach((b) => { b.mesh.geometry.dispose(); b.mesh.material.dispose(); });
      this.renderer?.dispose();
    } catch (e) { /* already gone */ }
    this.canvas?.remove();
    this.renderer = null;
    this.rings = []; this.beams = [];
  }
}

// Inert stand-in so duel code can call fx.* unconditionally
DuelFX.none = () => new Proxy({ ok: false }, { get: (t, k) => (k in t ? t[k] : () => {}) });

window.DuelFX = DuelFX;

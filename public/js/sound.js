// ============================================
// Sound System - fully synthesised with the Web Audio API.
// No audio files are needed for SFX (the old version fetched ~40 .ogg files that never existed).
// Background music is synthesised in music.js
// ============================================

class SoundManager {
  constructor(app) {
    this.app = app;
    this.audioContext = null;
    this.masterGain = null;
    this.musicGain = null;
    this.sfxGain = null;
    this.enabled = true;
    this.muted = false;
    this.masterVolume = 0.7;
    this.musicVolume = 0.32;
    this.sfxVolume = 0.8;
    this.currentMusic = null;
    this._musicTimer = null;
    this._lastPlayed = new Map();
    // background track (the uploaded song)
    this.bgMusic = null;
    this.bgMusicEnabled = true;
    this.bgMusicStarted = false;
    // browsers only allow audio after a real user gesture (click / key / touch).
    // Hover is NOT a gesture: creating the AudioContext from a hover handler is
    // what spammed "The AudioContext was not allowed to start" warnings.
    this._gestureSeen = false;
  }

  async init() {
    const unlock = () => {
      this._gestureSeen = true;
      this.ensureAudioContext();
    };
    document.addEventListener('click', unlock, { once: true });
    document.addEventListener('keydown', unlock, { once: true });
    document.addEventListener('touchstart', unlock, { once: true, passive: true });
    this.loadPreferences();
  }

  ensureAudioContext() {
    // No gesture yet: don't even create the context (that is the warning source).
    if (!this._gestureSeen) return null;
    if (!this.audioContext) {
      const Ctx = window.AudioContext || window.webkitAudioContext;
      if (!Ctx) return null;
      this.audioContext = new Ctx();
      this.masterGain = this.audioContext.createGain();
      this.musicGain = this.audioContext.createGain();
      this.sfxGain = this.audioContext.createGain();
      this.musicGain.connect(this.masterGain);
      this.sfxGain.connect(this.masterGain);
      this.masterGain.connect(this.audioContext.destination);
      const now = this.audioContext.currentTime;
      this.masterGain.gain.setValueAtTime(this.muted ? 0 : this.masterVolume, now);
      this.musicGain.gain.setValueAtTime(this.musicVolume, now);
      this.sfxGain.gain.setValueAtTime(this.sfxVolume, now);
    }
    if (this.audioContext.state === 'suspended') this.audioContext.resume?.()?.catch?.(() => {});
    return this.audioContext;
  }

  loadPreferences() {
    try {
      const p = JSON.parse(localStorage.getItem('yugioh_sound_prefs') || '{}');
      this.masterVolume = p.masterVolume ?? this.masterVolume;
      this.musicVolume = p.musicVolume ?? this.musicVolume;
      this.sfxVolume = p.sfxVolume ?? this.sfxVolume;
      this.enabled = p.enabled !== false;
      this.muted = p.muted === true;
      this.bgMusicEnabled = p.bgMusicEnabled !== false;
    } catch (e) { /* ignore */ }
  }

  savePreferences() {
    try {
      localStorage.setItem('yugioh_sound_prefs', JSON.stringify({
        masterVolume: this.masterVolume, musicVolume: this.musicVolume, sfxVolume: this.sfxVolume,
        enabled: this.enabled, muted: this.muted, bgMusicEnabled: this.bgMusicEnabled,
      }));
    } catch (e) { /* ignore */ }
  }

  // ---- building blocks -------------------------------------------------

  tone(ctx, dest, { freq, to = null, dur = 0.15, type = 'sine', vol = 0.3, delay = 0, attack = 0.005 }) {
    const t0 = ctx.currentTime + delay;
    const osc = ctx.createOscillator();
    const g = ctx.createGain();
    osc.type = type;
    osc.frequency.setValueAtTime(freq, t0);
    if (to) osc.frequency.exponentialRampToValueAtTime(Math.max(to, 1), t0 + dur);
    g.gain.setValueAtTime(0.0001, t0);
    g.gain.exponentialRampToValueAtTime(vol, t0 + attack);
    g.gain.exponentialRampToValueAtTime(0.0001, t0 + dur);
    osc.connect(g);
    g.connect(dest);
    osc.start(t0);
    osc.stop(t0 + dur + 0.05);
  }

  noise(ctx, dest, { dur = 0.2, vol = 0.25, delay = 0, freq = 1200, q = 0.7, type = 'bandpass', sweepTo = null }) {
    const t0 = ctx.currentTime + delay;
    const len = Math.max(1, Math.floor(ctx.sampleRate * dur));
    const buf = ctx.createBuffer(1, len, ctx.sampleRate);
    const data = buf.getChannelData(0);
    for (let i = 0; i < len; i++) data[i] = Math.random() * 2 - 1;
    const src = ctx.createBufferSource();
    src.buffer = buf;
    const filter = ctx.createBiquadFilter();
    filter.type = type;
    filter.Q.value = q;
    filter.frequency.setValueAtTime(freq, t0);
    if (sweepTo) filter.frequency.exponentialRampToValueAtTime(sweepTo, t0 + dur);
    const g = ctx.createGain();
    g.gain.setValueAtTime(vol, t0);
    g.gain.exponentialRampToValueAtTime(0.0001, t0 + dur);
    src.connect(filter);
    filter.connect(g);
    g.connect(dest);
    src.start(t0);
  }

  // Sound recipes (name -> function(ctx, dest))
  get recipes() {
    const T = (ctx, d, o) => this.tone(ctx, d, o);
    const N = (ctx, d, o) => this.noise(ctx, d, o);
    return {
      click: (c, d) => T(c, d, { freq: 700, to: 500, dur: 0.05, type: 'triangle', vol: 0.18 }),
      hover: (c, d) => T(c, d, { freq: 1200, dur: 0.025, type: 'sine', vol: 0.05 }),
      error: (c, d) => { T(c, d, { freq: 180, dur: 0.18, type: 'sawtooth', vol: 0.2 }); T(c, d, { freq: 140, dur: 0.22, type: 'sawtooth', vol: 0.2, delay: 0.1 }); },
      success: (c, d) => { T(c, d, { freq: 660, dur: 0.1, type: 'triangle', vol: 0.22 }); T(c, d, { freq: 990, dur: 0.18, type: 'triangle', vol: 0.22, delay: 0.09 }); },
      notification: (c, d) => { T(c, d, { freq: 880, dur: 0.1, type: 'sine', vol: 0.2 }); T(c, d, { freq: 1175, dur: 0.15, type: 'sine', vol: 0.2, delay: 0.11 }); },
      'modal-open': (c, d) => T(c, d, { freq: 300, to: 600, dur: 0.12, type: 'sine', vol: 0.15 }),
      'modal-close': (c, d) => T(c, d, { freq: 600, to: 300, dur: 0.1, type: 'sine', vol: 0.12 }),
      achievement: (c, d) => [523, 659, 784, 1047].forEach((f, i) => T(c, d, { freq: f, dur: 0.25, type: 'triangle', vol: 0.22, delay: i * 0.1 })),
      'level-up': (c, d) => [392, 523, 659, 784].forEach((f, i) => T(c, d, { freq: f, dur: 0.2, type: 'square', vol: 0.12, delay: i * 0.08 })),

      draw: (c, d) => N(c, d, { dur: 0.12, vol: 0.2, freq: 3000, sweepTo: 1200, q: 1 }),
      summon: (c, d) => { N(c, d, { dur: 0.25, vol: 0.2, freq: 400, sweepTo: 2500, q: 2 }); T(c, d, { freq: 220, to: 440, dur: 0.3, type: 'sawtooth', vol: 0.18 }); },
      'special-summon': (c, d) => { [392, 587, 784, 1175].forEach((f, i) => T(c, d, { freq: f, dur: 0.3, type: 'triangle', vol: 0.15, delay: i * 0.06 })); N(c, d, { dur: 0.4, vol: 0.12, freq: 800, sweepTo: 4000, q: 3 }); },
      set: (c, d) => { N(c, d, { dur: 0.08, vol: 0.25, freq: 900, q: 1 }); T(c, d, { freq: 150, dur: 0.08, type: 'sine', vol: 0.2 }); },
      'flip-summon': (c, d) => { N(c, d, { dur: 0.15, vol: 0.2, freq: 2000, sweepTo: 600, q: 1 }); T(c, d, { freq: 330, to: 660, dur: 0.2, type: 'triangle', vol: 0.18, delay: 0.05 }); },
      'activate-spell': (c, d) => { T(c, d, { freq: 520, to: 1040, dur: 0.35, type: 'sine', vol: 0.2 }); N(c, d, { dur: 0.3, vol: 0.08, freq: 3000, q: 4 }); },
      'activate-trap': (c, d) => { T(c, d, { freq: 300, to: 120, dur: 0.3, type: 'sawtooth', vol: 0.2 }); N(c, d, { dur: 0.15, vol: 0.2, freq: 600, q: 1 }); },
      'activate-monster': (c, d) => { T(c, d, { freq: 440, to: 880, dur: 0.25, type: 'square', vol: 0.12 }); },
      attack: (c, d) => { N(c, d, { dur: 0.22, vol: 0.3, freq: 3500, sweepTo: 300, q: 1 }); T(c, d, { freq: 90, dur: 0.2, type: 'sine', vol: 0.35, delay: 0.12 }); },
      'direct-attack': (c, d) => { N(c, d, { dur: 0.35, vol: 0.35, freq: 4000, sweepTo: 200, q: 1 }); T(c, d, { freq: 70, dur: 0.4, type: 'sine', vol: 0.45, delay: 0.2 }); },
      damage: (c, d) => { T(c, d, { freq: 120, to: 50, dur: 0.3, type: 'sine', vol: 0.45 }); N(c, d, { dur: 0.15, vol: 0.3, freq: 500, q: 0.5, type: 'lowpass' }); },
      destroy: (c, d) => { N(c, d, { dur: 0.5, vol: 0.35, freq: 1800, sweepTo: 100, q: 0.5, type: 'lowpass' }); T(c, d, { freq: 200, to: 40, dur: 0.45, type: 'sawtooth', vol: 0.2 }); },
      banish: (c, d) => { T(c, d, { freq: 900, to: 100, dur: 0.5, type: 'sine', vol: 0.2 }); N(c, d, { dur: 0.5, vol: 0.1, freq: 5000, sweepTo: 500, q: 2 }); },
      // ---- duel extras (restored from the animation round: wired to every duel event) ----
      'card-flip': (c, d) => { N(c, d, { dur: 0.09, vol: 0.2, freq: 5000, sweepTo: 1500, q: 1 }); T(c, d, { freq: 500, to: 900, dur: 0.1, type: 'triangle', vol: 0.12, delay: 0.04 }); },
      shuffle: (c, d) => { for (let i = 0; i < 6; i++) N(c, d, { dur: 0.05, vol: 0.12, freq: 3500 + i * 300, q: 1, delay: i * 0.045 }); },
      whoosh: (c, d) => N(c, d, { dur: 0.35, vol: 0.2, freq: 500, sweepTo: 4500, q: 0.8 }),
      impact: (c, d) => { T(c, d, { freq: 110, to: 35, dur: 0.4, type: 'sine', vol: 0.55 }); N(c, d, { dur: 0.25, vol: 0.3, freq: 900, sweepTo: 120, q: 0.6, type: 'lowpass' }); },
      negate: (c, d) => { T(c, d, { freq: 800, to: 100, dur: 0.35, type: 'sawtooth', vol: 0.22 }); N(c, d, { dur: 0.2, vol: 0.2, freq: 2500, q: 2, delay: 0.05 }); },
      heal: (c, d) => [523, 659, 784, 1047].forEach((f, i) => T(c, d, { freq: f, dur: 0.35, type: 'sine', vol: 0.14, delay: i * 0.07 })),
      'lp-warning': (c, d) => { T(c, d, { freq: 70, dur: 0.18, type: 'sine', vol: 0.5 }); T(c, d, { freq: 70, dur: 0.18, type: 'sine', vol: 0.4, delay: 0.22 }); },
      'chain-link': (c, d) => { T(c, d, { freq: 330, dur: 0.08, type: 'square', vol: 0.12 }); T(c, d, { freq: 440, dur: 0.12, type: 'square', vol: 0.12, delay: 0.08 }); N(c, d, { dur: 0.08, vol: 0.12, freq: 2000, q: 3, delay: 0.02 }); },
      cutscene: (c, d) => { T(c, d, { freq: 196, to: 392, dur: 0.5, type: 'sawtooth', vol: 0.12 }); N(c, d, { dur: 0.5, vol: 0.12, freq: 600, sweepTo: 6000, q: 2 }); },
      'turn-banner': (c, d) => { T(c, d, { freq: 98, dur: 0.6, type: 'sawtooth', vol: 0.2 }); T(c, d, { freq: 147, dur: 0.6, type: 'triangle', vol: 0.2, delay: 0.05 }); N(c, d, { dur: 0.4, vol: 0.1, freq: 400, sweepTo: 2500, q: 1 }); },
      'phase-change': (c, d) => T(c, d, { freq: 600, dur: 0.06, type: 'triangle', vol: 0.15 }),
      'turn-start': (c, d) => { T(c, d, { freq: 523, dur: 0.15, type: 'triangle', vol: 0.22 }); T(c, d, { freq: 784, dur: 0.25, type: 'triangle', vol: 0.22, delay: 0.12 }); },
      'turn-end': (c, d) => { T(c, d, { freq: 392, dur: 0.15, type: 'triangle', vol: 0.18 }); T(c, d, { freq: 294, dur: 0.2, type: 'triangle', vol: 0.18, delay: 0.12 }); },
      victory: (c, d) => [523, 659, 784, 1047, 784, 1047, 1319].forEach((f, i) => T(c, d, { freq: f, dur: 0.3, type: 'triangle', vol: 0.25, delay: i * 0.13 })),
      defeat: (c, d) => [392, 349, 311, 262].forEach((f, i) => T(c, d, { freq: f, dur: 0.45, type: 'sawtooth', vol: 0.15, delay: i * 0.22 })),
      'draw-game': (c, d) => { T(c, d, { freq: 440, dur: 0.3, type: 'triangle', vol: 0.2 }); T(c, d, { freq: 440, dur: 0.3, type: 'triangle', vol: 0.2, delay: 0.35 }); },

      buy: (c, d) => { T(c, d, { freq: 1400, dur: 0.08, type: 'square', vol: 0.12 }); T(c, d, { freq: 1900, dur: 0.15, type: 'square', vol: 0.12, delay: 0.07 }); },
      coin: (c, d) => { T(c, d, { freq: 1568, dur: 0.1, type: 'square', vol: 0.12 }); T(c, d, { freq: 2093, dur: 0.25, type: 'square', vol: 0.12, delay: 0.08 }); },
      'pack-open': (c, d) => { N(c, d, { dur: 0.6, vol: 0.2, freq: 500, sweepTo: 6000, q: 2 }); T(c, d, { freq: 200, to: 800, dur: 0.6, type: 'sawtooth', vol: 0.12 }); },
      'card-reveal': (c, d) => { T(c, d, { freq: 880, to: 1760, dur: 0.2, type: 'sine', vol: 0.2 }); N(c, d, { dur: 0.15, vol: 0.1, freq: 6000, q: 2 }); },
    };
  }

  play(name, options = {}) {
    if (!this.enabled || this.muted) return null;
    const ctx = this.ensureAudioContext();
    if (!ctx) return null;
    const recipe = this.recipes[name];
    if (!recipe) return null;

    // throttle identical sounds (hover spam)
    const now = performance.now();
    if (now - (this._lastPlayed.get(name) || 0) < 40) return null;
    this._lastPlayed.set(name, now);

    const out = ctx.createGain();
    out.gain.value = options.volume ?? 1;
    out.connect(this.sfxGain);
    try { recipe(ctx, out); } catch (e) { console.warn('Sound failed:', name, e); }
    return { stop() {} };
  }

  playSafe(name, options = {}) {
    try { return this.play(name, options); } catch (e) { return null; }
  }

  playRandom(baseName, count, options = {}) {
    return this.play(baseName, options);
  }

  // music itself lives in music.js
  _updateMusicBtn() {
    const btn = document.getElementById('music-btn');
    if (!btn) return;
    const on = this.bgMusicEnabled && !this.muted;
    btn.classList.toggle('active', on);
    btn.setAttribute('aria-pressed', String(on));
    const icon = btn.querySelector('i');
    if (icon) icon.className = on ? 'fa-solid fa-music' : 'fa-solid fa-volume-xmark';
    const mood = window.DMMusic?.want ? this.app?.i18n?.t(`music.mood.${window.DMMusic.want}`) : '';
    const label = this.app?.i18n?.t(this.bgMusicEnabled ? 'music.on' : 'music.off') || '';
    btn.title = mood ? `${label} — ${mood}` : label;
    btn.setAttribute('aria-label', btn.title);
  }

  // ---- volume / mute ------------------------------------------------------

  setMasterVolume(v) {
    this.masterVolume = Math.max(0, Math.min(1, v));
    if (this.masterGain && this.audioContext) {
      const g = this.muted ? 0 : this.masterVolume;
      this.masterGain.gain.setTargetAtTime(g, this.audioContext.currentTime, 0.03);
    }
    this.savePreferences();
  }

  setMusicVolume(v) {
    this.musicVolume = Math.max(0, Math.min(1, v));
    if (this.musicGain && this.audioContext) {
      this.musicGain.gain.setTargetAtTime(this.musicVolume, this.audioContext.currentTime, 0.04);
    }
    if (this.bgMusic) this.bgMusic.volume = this.bgMusicVolume();
    this.savePreferences();
  }

  setSfxVolume(v) {
    this.sfxVolume = Math.max(0, Math.min(1, v));
    if (this.sfxGain && this.audioContext) {
      this.sfxGain.gain.setTargetAtTime(this.sfxVolume, this.audioContext.currentTime, 0.03);
    }
    this.savePreferences();
  }

  toggleMute() {
    this.muted = !this.muted;
    if (this.masterGain && this.audioContext) {
      const g = this.muted ? 0 : this.masterVolume;
      this.masterGain.gain.setTargetAtTime(g, this.audioContext.currentTime, 0.04);
    }
    if (this.muted) {
      this.stopMusic();
      this.stopBackgroundMusic();
    } else if (this.bgMusicEnabled) {
      this.startBackgroundMusic();
    }
    this._updateMusicBtn();
    this.savePreferences();
    return this.muted;
  }

  setEnabled(enabled) {
    this.enabled = enabled;
    if (!enabled) this.stopMusic();
    this.savePreferences();
  }
}

window.SoundManager = SoundManager;

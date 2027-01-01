// Original soundtrack for Duel Master — ancient Egyptian / duel-monster moods, synthesised live.
// Instruments: ney flute, oud plucks, warm strings, brass, choir pad, frame drums and taiko.
// No audio files and no copyright. Every 8-bar phrase is rebuilt with variations.
// Audio design: steady look-ahead clock, gentle master EQ/compression, soft filtered voices
// and a short smooth reverb so the mix stays clean on phone speakers.
(() => {
  const mtof = (m) => 440 * 2 ** ((m - 69) / 12);

  // Scales (semitones from the root). "egyptian" is the double-harmonic / phrygian-dominant sound.
  const SCALES = {
    egyptian: [0, 1, 4, 5, 7, 8, 11],
    harmonic: [0, 2, 3, 5, 7, 8, 11],
    minor: [0, 2, 3, 5, 7, 8, 10],
    phrygian: [0, 1, 3, 5, 7, 8, 10],
    dorian: [0, 2, 3, 5, 7, 9, 10],
    major: [0, 2, 4, 5, 7, 9, 11],
  };
  const QUAL = {
    min: [0, 3, 7], maj: [0, 4, 7], min7: [0, 3, 7, 10], maj7: [0, 4, 7, 11],
    sus4: [0, 5, 7], dim: [0, 3, 6], add9: [0, 4, 7, 14],
  };
  // 16-step patterns: null = rest. Bass offsets are semitones from the bar root.
  const K = (s) => s.split(' ').map((v) => (v === '.' ? null : Number(v)));
  const H = (s) => s.split(' ').map((c) => (c === '1' ? 1 : c === '2' ? 0.6 : 0));

  // Motifs are [step in 2 bars (0..31), scale degree, length in 16ths].
  const MOTIFS = {
    pharaohA: [
      [0, 4, 6], [8, 3, 4], [12, 2, 4], [16, 4, 6], [24, 5, 4], [28, 4, 4],
    ],
    pharaohB: [
      [0, 2, 4], [4, 3, 4], [8, 4, 6], [16, 5, 4], [20, 4, 4], [24, 2, 8],
    ],
    bazaarA: [
      [2, 4, 2], [6, 3, 2], [8, 4, 2], [12, 2, 4], [18, 3, 2], [20, 4, 2], [24, 0, 6],
    ],
    bazaarB: [
      [0, 4, 2], [4, 5, 2], [6, 4, 2], [10, 2, 2], [14, 3, 4], [20, 4, 2], [24, 2, 6],
    ],
    battleA: [
      [0, 4, 4], [4, 4, 2], [6, 5, 2], [8, 4, 4], [12, 3, 2], [14, 2, 2],
      [16, 4, 4], [20, 7, 4], [24, 5, 4], [28, 4, 4],
    ],
    battleB: [
      [0, 7, 4], [4, 6, 2], [6, 5, 2], [8, 4, 4], [12, 5, 4],
      [16, 4, 2], [18, 5, 2], [20, 4, 4], [24, 2, 8],
    ],
    mournA: [
      [0, 4, 8], [10, 3, 6], [16, 2, 8], [26, 1, 6],
    ],
    mournB: [
      [0, 4, 6], [8, 5, 4], [12, 4, 4], [16, 2, 10], [28, 0, 4],
    ],
  };

  // Moods. Layers are volume multipliers (0..1+).
  const MOODS = {
    lobby: {
      bpm: 76, root: 50, scale: 'egyptian', swing: 0.1,
      prog: [[0, 'min'], [1, 'maj'], [0, 'min'], [5, 'min'], [8, 'maj'], [1, 'maj'], [0, 'min'], [7, 'min']],
      motifs: ['pharaohA', 'pharaohB'],
      layers: { pad: 0.55, strings: 0.28, oud: 0.42, ney: 0.5, bass: 0.34, drums: 0.32, taiko: 0.2, choir: 0.2 },
      arps: [K('0 . 2 3 . 2 4 . 0 . 2 3 4 . 2 .'), K('0 2 . 3 2 . 4 . 0 2 . 3 2 4 . 2'), K('0 . . 2 . 3 . 4 0 . . 2 . 3 4 .')],
      bass: K('0 . . . 0 . . 7 . . 0 . 7 . 10 .'),
      dum: H('1 . . . . . 1 . . . 1 . . . . .'),
      tek: H('. . . 1 . . . . . 2 . . . . 1 .'),
      frame: H('. . 1 . . 1 . . . . 1 . . 1 . .'),
      taiko: H('1 . . . . . . . . . . . 1 . . .'),
    },
    deck: {
      bpm: 86, root: 52, scale: 'egyptian', swing: 0.14,
      prog: [[0, 'min'], [0, 'min'], [5, 'min'], [1, 'maj'], [0, 'min'], [8, 'maj'], [7, 'min'], [1, 'maj']],
      motifs: ['pharaohA', 'bazaarA'],
      layers: { pad: 0.48, strings: 0.22, oud: 0.5, ney: 0.32, bass: 0.36, drums: 0.42, taiko: 0.14, choir: 0.14 },
      arps: [K('0 2 1 3 . 2 4 2 0 2 1 3 4 . 2 1'), K('0 . 2 1 3 . 2 4 0 . 2 1 3 2 4 .')],
      bass: K('0 . 0 . 7 . 0 . 0 . 12 . 7 . 10 .'),
      dum: H('1 . . . . . 1 . . . . . 1 . . .'),
      tek: H('. . . 1 . 1 . . . . 2 . . . 1 1'),
      frame: H('1 . 1 . 1 . 1 . 1 . 1 . 1 . 1 .'),
      rim: H('. . . 1 . . . . . . . 1 . . . .'),
    },
    shop: {
      bpm: 96, root: 55, scale: 'dorian', swing: 0.22,
      prog: [[0, 'min'], [5, 'min'], [7, 'maj'], [0, 'min'], [3, 'maj'], [5, 'min'], [7, 'sus4'], [0, 'min']],
      motifs: ['bazaarA', 'bazaarB'],
      layers: { pad: 0.38, strings: 0.18, oud: 0.58, ney: 0.36, bass: 0.38, drums: 0.52, taiko: 0.12, choir: 0.08 },
      arps: [K('0 1 2 3 2 1 0 2 1 2 3 4 3 2 1 0'), K('0 . 2 1 3 . 2 4 0 . 2 1 3 . 2 4')],
      bass: K('0 . 7 . 0 . 12 . 0 . 7 . 10 . 7 .'),
      dum: H('1 . . . 1 . . . 1 . . . 1 . 1 .'),
      tek: H('. . 1 . . 1 . 1 . . 1 . . 1 . 1'),
      frame: H('1 . 1 1 . 1 1 . 1 . 1 1 . 1 1 .'),
      shaker: H('. 1 . 1 . 1 . 1 . 1 . 1 . 1 . 1'),
    },
    learn: {
      bpm: 72, root: 53, scale: 'egyptian', swing: 0.08,
      prog: [[0, 'min'], [5, 'min'], [8, 'maj'], [1, 'maj'], [0, 'min'], [7, 'min'], [5, 'min'], [0, 'min']],
      motifs: ['pharaohA', 'mournB'],
      layers: { pad: 0.6, strings: 0.3, oud: 0.3, ney: 0.52, bass: 0.22, drums: 0.14, taiko: 0.08, choir: 0.26 },
      arps: [K('0 . 2 . 3 . 2 . 4 . 2 . 3 . 1 .'), K('0 . . 2 . 3 . 2 . 4 . . 3 . 2 .')],
      bass: K('0 . . . 7 . . . 0 . . . 12 . 7 .'),
      dum: H('1 . . . . . . . . . . . 1 . . .'),
      frame: H('. . 1 . . . 1 . . . 1 . . . 1 .'),
    },
    calm: {
      bpm: 100, root: 50, scale: 'egyptian', swing: 0.08,
      prog: [[0, 'min'], [0, 'min'], [5, 'min'], [7, 'min'], [8, 'maj'], [5, 'min'], [1, 'maj'], [0, 'min']],
      motifs: ['pharaohA', 'battleA'],
      layers: { pad: 0.5, strings: 0.28, oud: 0.48, ney: 0.46, bass: 0.42, drums: 0.5, taiko: 0.3, choir: 0.16 },
      arps: [K('0 2 1 3 2 4 3 2 0 2 1 3 4 3 2 1'), K('0 1 2 3 2 1 0 2 1 2 3 4 3 2 1 0')],
      bass: K('0 . 0 0 . . 7 . 0 . 0 0 . . 10 .'),
      dum: H('1 . . . . . 1 . . . . . 1 . . .'),
      tek: H('. . . . 2 . . . . . . . 2 . . 1'),
      frame: H('1 . 1 . 1 . 1 . 1 . 1 . 1 . 1 1'),
      taiko: H('1 . . . . . . . . . . . 1 . . .'),
    },
    power: {
      bpm: 138, root: 52, scale: 'egyptian', swing: 0.02,
      prog: [[0, 'min'], [1, 'maj'], [0, 'min'], [7, 'min'], [8, 'maj'], [5, 'min'], [1, 'maj'], [0, 'min']],
      motifs: ['battleA', 'battleB'],
      layers: { pad: 0.44, strings: 0.38, oud: 0.55, ney: 0.4, brass: 0.42, bass: 0.5, drums: 0.72, taiko: 0.55, choir: 0.22 },
      arps: [K('0 2 1 3 2 4 3 2 0 2 1 3 4 3 2 4'), K('0 1 0 2 1 3 2 1 0 1 0 2 3 2 1 0')],
      bass: K('0 0 . 0 0 . 0 0 0 0 . 0 7 . 12 .'),
      dum: H('1 . . 1 . . 1 . 1 . . 1 . . 1 .'),
      tek: H('. . . . 2 . . 1 . . . . 2 . . 1'),
      frame: H('1 . 1 . 1 . 1 . 1 . 1 . 1 . 1 .'),
      taiko: H('1 . . . 1 . . . 1 . . . 1 . 1 .'),
      crash: H('1 . . . . . . . . . . . . . . .'),
    },
    danger: {
      bpm: 122, root: 48, scale: 'phrygian', swing: 0.04,
      prog: [[0, 'min'], [1, 'maj'], [0, 'min'], [5, 'min'], [1, 'maj'], [0, 'min'], [8, 'maj'], [7, 'min']],
      motifs: ['battleB', 'pharaohB'],
      layers: { pad: 0.58, strings: 0.34, oud: 0.46, ney: 0.42, brass: 0.36, bass: 0.52, drums: 0.66, taiko: 0.5, choir: 0.3 },
      arps: [K('0 1 0 2 1 3 2 1 0 1 0 2 3 2 1 0'), K('0 . 1 0 2 1 3 1 0 . 1 0 2 3 2 1')],
      bass: K('0 . 0 . 1 . 0 . 0 . 0 . 1 . 5 .'),
      dum: H('1 . . 1 . . 1 . 1 . 1 . . . 1 .'),
      tek: H('. . . . 2 . . . . . 1 . 2 . . 2'),
      frame: H('1 1 . 1 1 . 1 1 1 . 1 1 . 1 1 .'),
      taiko: H('1 . . . . . 1 . . . . . 1 . . .'),
    },
    victory: {
      bpm: 130, root: 50, scale: 'major', swing: 0,
      prog: [[0, 'maj'], [5, 'maj'], [7, 'maj'], [0, 'maj'], [3, 'maj'], [5, 'maj'], [7, 'maj'], [0, 'maj']],
      motifs: ['battleA', 'bazaarB'],
      layers: { pad: 0.5, strings: 0.4, oud: 0.5, ney: 0.42, brass: 0.5, bass: 0.46, drums: 0.7, taiko: 0.5, choir: 0.24 },
      arps: [K('0 1 2 3 4 3 2 1 0 1 2 3 4 5 4 3')],
      bass: K('0 0 . 0 0 . 7 . 0 0 . 0 7 . 12 .'),
      dum: H('1 . . 1 . . 1 . 1 . . 1 . . 1 .'),
      tek: H('. . . . 2 . . . . . . . 2 . . 1'),
      frame: H('1 . 1 . 1 . 1 . 1 . 1 . 1 . 1 1'),
      crash: H('1 . . . . . . . 1 . . . . . . .'),
    },
    defeat: {
      bpm: 66, root: 48, scale: 'harmonic', swing: 0.08,
      prog: [[0, 'min'], [5, 'min'], [3, 'maj'], [0, 'min'], [8, 'maj'], [5, 'min'], [1, 'maj'], [0, 'min']],
      motifs: ['mournA', 'mournB'],
      layers: { pad: 0.62, strings: 0.35, oud: 0.28, ney: 0.56, bass: 0.24, drums: 0.1, taiko: 0, choir: 0.3 },
      arps: [K('0 . . 2 . . 1 . . . 0 . . . . .')],
      bass: K('0 . . . . . . . 0 . . . 7 . . .'),
      dum: H('1 . . . . . . . . . . . . . . .'),
      frame: H('. . . . 1 . . . . . . . 1 . . .'),
    },
  };

  const clamp = (v, lo, hi) => Math.max(lo, Math.min(hi, v));

  const Music = {
    want: 'lobby', now: 'lobby', heat: 0, step: 0, bar: 0, phrase: 0,
    playing: false, timer: null, nextTime: 0, ctx: null, notes: {},
    phraseNotes: [], motifPick: 0, pendingMood: null, _lastHeat: -1,

    init(ctx, dest) {
      this.ctx = ctx;
      const c = ctx;

      // Master chain: gentle high-pass removes rumble, soft low-pass removes digital hiss,
      // a slow compressor glues the layers without pumping.
      this.out = c.createGain();
      this.out.gain.value = 0;
      this.out.connect(dest);

      this.comp = c.createDynamicsCompressor();
      this.comp.threshold.value = -15;
      this.comp.knee.value = 20;
      this.comp.ratio.value = 2.8;
      this.comp.attack.value = 0.012;
      this.comp.release.value = 0.28;
      this.comp.connect(this.out);

      this.tone = c.createBiquadFilter();
      this.tone.type = 'lowpass';
      this.tone.frequency.value = 9200;
      this.tone.Q.value = 0.45;
      this.tone.connect(this.comp);

      this.hp = c.createBiquadFilter();
      this.hp.type = 'highpass';
      this.hp.frequency.value = 32;
      this.hp.Q.value = 0.5;
      this.hp.connect(this.tone);

      this.mix = c.createGain();
      this.mix.gain.value = 0.92;
      this.mix.connect(this.hp);

      // reverb: short, dark, smooth hall (low CPU on phones)
      this.reverb = c.createConvolver();
      this.reverb.buffer = this.makeImpulse(1.8, 2.6);
      this.revDamp = c.createBiquadFilter();
      this.revDamp.type = 'lowpass';
      this.revDamp.frequency.value = 4200;
      this.revDamp.Q.value = 0.4;
      this.revGain = c.createGain();
      this.revGain.gain.value = 0.3;
      this.reverb.connect(this.revDamp).connect(this.revGain).connect(this.mix);

      // tempo-synced dotted-eighth delay with damped feedback
      this.delay = c.createDelay(1.5);
      this.delay.delayTime.value = 0.42;
      this.delayFilter = c.createBiquadFilter();
      this.delayFilter.type = 'lowpass';
      this.delayFilter.frequency.value = 1700;
      this.delayFilter.Q.value = 0.4;
      this.delayFb = c.createGain();
      this.delayFb.gain.value = 0.26;
      this.delayMix = c.createGain();
      this.delayMix.gain.value = 0.16;
      this.delay.connect(this.delayFilter);
      this.delayFilter.connect(this.delayFb);
      this.delayFb.connect(this.delay);
      this.delayFilter.connect(this.delayMix);
      this.delayMix.connect(this.mix);

      // instrument buses
      this.padBus = c.createGain();
      this.padBus.gain.value = 0.86;
      this.padFilter = c.createBiquadFilter();
      this.padFilter.type = 'lowpass';
      this.padFilter.frequency.value = 1300;
      this.padFilter.Q.value = 0.55;
      this.padBus.connect(this.padFilter);
      this.padFilter.connect(this.mix);
      this.padFilter.connect(this.reverb);

      this.stringsBus = c.createGain();
      this.stringsBus.gain.value = 0.8;
      this.stringsFilter = c.createBiquadFilter();
      this.stringsFilter.type = 'lowpass';
      this.stringsFilter.frequency.value = 2100;
      this.stringsFilter.Q.value = 0.5;
      this.stringsBus.connect(this.stringsFilter);
      this.stringsFilter.connect(this.mix);
      this.stringsFilter.connect(this.reverb);

      this.pluckBus = c.createGain();
      this.pluckBus.gain.value = 0.9;
      this.pluckFilter = c.createBiquadFilter();
      this.pluckFilter.type = 'lowpass';
      this.pluckFilter.frequency.value = 2700;
      this.pluckFilter.Q.value = 0.5;
      this.pluckBus.connect(this.pluckFilter);
      this.pluckFilter.connect(this.mix);
      this.pluckFilter.connect(this.delay);
      this.pluckFilter.connect(this.reverb);

      this.leadBus = c.createGain();
      this.leadBus.gain.value = 0.86;
      this.leadBus.connect(this.mix);
      this.leadBus.connect(this.delay);
      this.leadBus.connect(this.reverb);

      this.bassBus = c.createGain();
      this.bassBus.gain.value = 0.9;
      this.bassBus.connect(this.mix);

      this.drumBus = c.createGain();
      this.drumBus.gain.value = 0.84;
      this.drumBus.connect(this.mix);
      this.drumBus.connect(this.reverb);

      // soft pink noise buffer (less hiss than white noise)
      const len = Math.floor(c.sampleRate * 1.5);
      this.noiseBuf = c.createBuffer(1, len, c.sampleRate);
      const d = this.noiseBuf.getChannelData(0);
      let b0 = 0, b1 = 0, b2 = 0;
      for (let i = 0; i < len; i++) {
        const white = Math.random() * 2 - 1;
        b0 = 0.99765 * b0 + white * 0.099046;
        b1 = 0.963 * b1 + white * 0.2965164;
        b2 = 0.57 * b2 + white * 1.0526913;
        d[i] = clamp((b0 + b1 + b2 + white * 0.1848) * 0.22, -1, 1);
      }

      // resume after browser / phone interruptions only on a real gesture
      for (const ev of ['pointerup', 'click', 'keydown', 'touchstart']) {
        document.addEventListener(ev, () => {
          if (this.playing && c.state === 'suspended' && !document.hidden) {
            c.resume().then(() => { this.nextTime = c.currentTime + 0.08; }).catch(() => {});
          }
        }, { passive: true });
      }
      document.addEventListener('visibilitychange', () => {
        if (!this.playing || !this.ctx) return;
        if (document.hidden) {
          this.ctx.suspend().catch(() => {});
        } else {
          this.ctx.resume()
            .then(() => { this.nextTime = this.ctx.currentTime + 0.1; })
            .catch(() => {});
        }
      });
    },

    makeImpulse(seconds, decay) {
      const c = this.ctx;
      const len = Math.floor(c.sampleRate * seconds);
      const buf = c.createBuffer(2, len, c.sampleRate);
      const pre = Math.floor(c.sampleRate * 0.008);
      for (let ch = 0; ch < 2; ch++) {
        const data = buf.getChannelData(ch);
        let smooth = 0;
        for (let i = 0; i < len; i++) {
          if (i < pre) { data[i] = 0; continue; }
          const t = (i - pre) / (len - pre);
          const n = Math.random() * 2 - 1;
          smooth = smooth * 0.72 + n * 0.28;
          data[i] = smooth * Math.pow(1 - t, decay) * (0.9 - 0.2 * t);
        }
      }
      return buf;
    },

    start(ctx, dest) {
      if (!this.ctx) this.init(ctx, dest);
      if (!this.ctx) return;
      const t = ctx.currentTime;
      this.out.gain.cancelScheduledValues(t);
      this.out.gain.setValueAtTime(Math.max(0.0001, this.out.gain.value), t);
      this.out.gain.linearRampToValueAtTime(1, t + 0.35);
      const wasPlaying = this.playing;
      this.playing = true;
      if (this.timer) return;
      this.now = MOODS[this.want] ? this.want : 'lobby';
      this.pendingMood = null;
      this.applyMood(this.now, true);
      this.nextTime = t + 0.08;
      this.step = 0; this.bar = 0; this.phrase = 0;
      if (!wasPlaying) this._lastHeat = -1;
      this.timer = setInterval(() => this.tick(), 25);
    },

    stop() {
      this.playing = false;
      clearInterval(this.timer);
      this.timer = null;
      this.pendingMood = null;
      if (!this.ctx) return;
      const t = this.ctx.currentTime;
      this.out.gain.cancelScheduledValues(t);
      this.out.gain.setTargetAtTime(0.0001, t, 0.18);
    },

    set(mood, heat = 0) {
      if (!MOODS[mood]) mood = 'lobby';
      heat = clamp(Number(heat) || 0, 0, 1);
      const changed = mood !== this.want;
      this.want = mood;
      this.heat = heat;
      if (!this.playing || !this.ctx) return;
      if (changed) {
        const instant = ['victory', 'defeat'].includes(mood) || ['victory', 'defeat'].includes(this.now);
        if (instant) {
          this.swapMood(mood);
        } else {
          this.pendingMood = mood;
        }
      }
      if (changed || Math.abs(heat - this._lastHeat) > 0.025) {
        this._lastHeat = heat;
        this.updateTone();
      }
    },

    updateTone() {
      if (!this.ctx) return;
      const t = this.ctx.currentTime;
      const heat = ['victory', 'defeat'].includes(this.want) ? 0 : this.heat;
      this.padFilter.frequency.cancelScheduledValues(t);
      this.padFilter.frequency.setTargetAtTime(1200 + heat * 900, t, 0.8);
      this.pluckFilter.frequency.cancelScheduledValues(t);
      this.pluckFilter.frequency.setTargetAtTime(2500 + heat * 950, t, 0.8);
      this.stringsFilter.frequency.cancelScheduledValues(t);
      this.stringsFilter.frequency.setTargetAtTime(1900 + heat * 700, t, 0.8);
    },

    swapMood(mood) {
      const t = this.ctx.currentTime;
      // short duck under the new mood so the change is soft, never a click
      this.out.gain.cancelScheduledValues(t);
      this.out.gain.setTargetAtTime(0.28, t, 0.06);
      this.out.gain.setTargetAtTime(1, t + 0.26, 0.32);
      this.now = mood;
      this.pendingMood = null;
      this.applyMood(mood, true);
      this.bar = 0; this.step = 0; this.phrase = 0;
      this.updateTone();
    },

    applyMood(mood, reset) {
      const m = MOODS[mood];
      if (!m || !this.ctx) return;
      const t = this.ctx.currentTime;
      const beat = 60 / m.bpm;
      this.delay.delayTime.cancelScheduledValues(t);
      this.delay.delayTime.setTargetAtTime(Math.min(1.4, beat * 0.75), t, 0.3);
      this.delayFb.gain.value = mood === 'defeat' ? 0.34 : 0.25;
      this.delayMix.gain.value = mood === 'defeat' ? 0.28 : 0.16;
      this.revGain.gain.value = ['power', 'victory'].includes(mood) ? 0.22 : 0.3;
      if (reset) {
        this.motifPick = 0;
        this.phraseNotes = [];
        this.notes = {};
      }
      this.updateTone();
    },

    tick() {
      const c = this.ctx;
      if (!c || c.state !== 'running' || !this.playing) return;
      const now = c.currentTime;
      // After a timer stall or resume, start from a clean point instead of bursting old notes.
      if (this.nextTime < now - 0.04) this.nextTime = now + 0.06;
      if (this.nextTime > now + 0.7) this.nextTime = now + 0.08;
      const horizon = now + 0.2;
      while (this.nextTime < horizon) {
        this.playStep(this.nextTime);
        this.nextTime += this.stepDur();
        this.step++;
        if (this.step % 16 === 0) {
          this.bar++;
          if (this.pendingMood) {
            const next = this.pendingMood;
            this.pendingMood = null;
            this.now = next;
            this.applyMood(next, true);
            this.bar = 0;
            this.step = 0;
          }
        }
      }
    },

    stepDur() {
      const m = MOODS[this.now] || MOODS.lobby;
      // Fixed tempo per mood: heat changes tone and layers, never the clock.
      return 60 / m.bpm / 4;
    },

    // ---- phrase generator: the part that keeps the music from repeating ----------------

    buildPhrase(m, phrase) {
      const scale = SCALES[m.scale] || SCALES.egyptian;
      void scale;
      const list = [];
      const [A, B] = m.motifs;
      const orders = [
        [A, A, B, A], [A, B, A, B], [B, A, B, A], [A, B, B, A],
        [A, A, B, B], [B, A, A, B], [A, B, A, A], [B, B, A, A],
      ];
      const order = orders[(phrase * 3 + this.motifPick) % orders.length];
      this.motifPick++;
      const shift = [0, 0, 1, 0, -1, 0, 2, 0][phrase % 8];
      const octLift = phrase % 8 >= 6 ? 7 : 0;

      order.forEach((name, cell) => {
        const motif = MOTIFS[name] || MOTIFS[A];
        for (const [st, deg, len] of motif) {
          const d = deg + shift + octLift;
          if (Math.random() < 0.12 && st > 0) {
            list.push({ s: cell * 32 + st - 1, deg: d - 1, len: 1, vol: 0.55 });
          }
          if (len >= 6 && Math.random() < 0.3) {
            const split = 2 + Math.floor(Math.random() * 2);
            list.push({ s: cell * 32 + st, deg: d, len: split, vol: 1 });
            list.push({ s: cell * 32 + st + split, deg: d + (Math.random() < 0.5 ? 1 : -1), len: len - split, vol: 0.82 });
          } else {
            list.push({ s: cell * 32 + st, deg: d, len, vol: 1 });
          }
        }
      });

      if (phrase % 2 === 1) {
        const last = list[list.length - 1];
        if (last) list.push({ s: Math.min(127, last.s + last.len), deg: last.deg + 2, len: 3, vol: 0.58 });
      }
      return list;
    },

    // ---- instruments ------------------------------------------------------
    // All voices are gently filtered and short-tailed so layers never pile up into noise.

    // oud / plucked string: warm woody attack, soft decay
    oud(freq, t, dur, vol) {
      const c = this.ctx;
      const g = c.createGain();
      const lp = c.createBiquadFilter();
      lp.type = 'lowpass';
      lp.Q.value = 0.6;
      lp.frequency.setValueAtTime(2100, t);
      lp.frequency.exponentialRampToValueAtTime(650, t + Math.max(0.08, dur));
      g.gain.setValueAtTime(0.0001, t);
      g.gain.exponentialRampToValueAtTime(Math.max(0.0002, vol), t + 0.01);
      g.gain.exponentialRampToValueAtTime(0.0001, t + Math.max(0.1, dur));

      const o1 = c.createOscillator();
      o1.type = 'sawtooth';
      o1.frequency.value = freq;
      const o2 = c.createOscillator();
      o2.type = 'triangle';
      o2.frequency.value = freq * 2;
      o2.detune.value = 3;
      const g2 = c.createGain();
      g2.gain.value = 0.28;
      o1.connect(lp);
      o2.connect(g2).connect(lp);
      lp.connect(g).connect(this.pluckBus);
      for (const o of [o1, o2]) { o.start(t); o.stop(t + dur + 0.08); }
    },

    // ney / duduk flute: soft breath, slow attack, gentle delayed vibrato
    ney(freq, t, dur, vol) {
      const c = this.ctx;
      const g = c.createGain();
      const o = c.createOscillator();
      const o2 = c.createOscillator();
      const g2 = c.createGain();
      const lfo = c.createOscillator();
      const lfoG = c.createGain();
      o.type = 'sine';
      o2.type = 'triangle';
      o.frequency.setValueAtTime(freq * 0.99, t);
      o.frequency.exponentialRampToValueAtTime(freq, t + 0.06);
      o2.frequency.value = freq;
      g2.gain.value = 0.12;
      lfo.frequency.value = 4.8;
      lfoG.gain.setValueAtTime(0, t);
      lfoG.gain.linearRampToValueAtTime(freq * 0.004, t + Math.min(0.35, dur * 0.4));
      lfo.connect(lfoG);
      lfoG.connect(o.frequency);
      lfoG.connect(o2.frequency);

      const lp = c.createBiquadFilter();
      lp.type = 'lowpass';
      lp.frequency.value = 1900;
      lp.Q.value = 0.5;
      g.gain.setValueAtTime(0.0001, t);
      g.gain.linearRampToValueAtTime(Math.max(0.0002, vol), t + Math.min(0.085, dur * 0.3));
      g.gain.setValueAtTime(vol * 0.82, t + dur * 0.65);
      g.gain.exponentialRampToValueAtTime(0.0001, t + dur + 0.16);
      o.connect(lp);
      o2.connect(g2).connect(lp);
      lp.connect(g).connect(this.leadBus);
      for (const n of [o, o2, lfo]) { n.start(t); n.stop(t + dur + 0.22); }

      // very soft breath layer, band-limited
      const s = c.createBufferSource();
      const f = c.createBiquadFilter();
      const ng = c.createGain();
      s.buffer = this.noiseBuf;
      s.loop = true;
      f.type = 'bandpass';
      f.frequency.value = clamp(freq * 2.2, 500, 2400);
      f.Q.value = 1.4;
      ng.gain.setValueAtTime(0.0001, t);
      ng.gain.linearRampToValueAtTime(vol * 0.06, t + 0.07);
      ng.gain.exponentialRampToValueAtTime(0.0001, t + Math.min(0.28, dur));
      s.connect(f).connect(ng).connect(this.leadBus);
      s.start(t);
      s.stop(t + Math.min(0.36, dur + 0.08));
    },

    strings(freq, t, dur, vol) {
      const c = this.ctx;
      const g = c.createGain();
      const lp = c.createBiquadFilter();
      lp.type = 'lowpass';
      lp.Q.value = 0.5;
      lp.frequency.setValueAtTime(850, t);
      lp.frequency.linearRampToValueAtTime(1750, t + dur * 0.5);
      g.gain.setValueAtTime(0.0001, t);
      g.gain.linearRampToValueAtTime(Math.max(0.0002, vol), t + Math.min(0.65, dur * 0.35));
      g.gain.setValueAtTime(vol * 0.78, t + dur * 0.75);
      g.gain.exponentialRampToValueAtTime(0.0001, t + dur + 0.45);
      for (const det of [-6, 5]) {
        const o = c.createOscillator();
        const og = c.createGain();
        o.type = 'sawtooth';
        o.frequency.value = freq;
        o.detune.value = det;
        og.gain.value = 0.36;
        o.connect(og).connect(lp);
        o.start(t);
        o.stop(t + dur + 0.55);
      }
      lp.connect(g).connect(this.stringsBus);
    },

    padVoice(freq, t, dur, vol, shape = 'triangle') {
      const c = this.ctx;
      const g = c.createGain();
      g.gain.setValueAtTime(0.0001, t);
      g.gain.linearRampToValueAtTime(Math.max(0.0002, vol), t + Math.min(0.85, dur * 0.35));
      g.gain.setValueAtTime(vol, t + dur * 0.7);
      g.gain.exponentialRampToValueAtTime(0.0001, t + dur + 0.55);
      for (const det of [-5, 5]) {
        const o = c.createOscillator();
        const og = c.createGain();
        o.type = shape;
        o.frequency.value = freq;
        o.detune.value = det;
        og.gain.value = 0.5;
        o.connect(og).connect(g);
        o.start(t);
        o.stop(t + dur + 0.65);
      }
      g.connect(this.padBus);
    },

    brass(freq, t, dur, vol) {
      const c = this.ctx;
      const g = c.createGain();
      const lp = c.createBiquadFilter();
      lp.type = 'lowpass';
      lp.Q.value = 0.5;
      lp.frequency.setValueAtTime(450, t);
      lp.frequency.exponentialRampToValueAtTime(1800, t + 0.08);
      lp.frequency.exponentialRampToValueAtTime(950, t + Math.max(0.1, dur));
      g.gain.setValueAtTime(0.0001, t);
      g.gain.exponentialRampToValueAtTime(Math.max(0.0002, vol), t + 0.025);
      g.gain.setValueAtTime(vol * 0.78, t + dur * 0.6);
      g.gain.exponentialRampToValueAtTime(0.0001, t + dur + 0.1);
      const o = c.createOscillator();
      const o2 = c.createOscillator();
      const g2 = c.createGain();
      o.type = 'sawtooth';
      o.frequency.value = freq;
      o2.type = 'triangle';
      o2.frequency.value = freq;
      o2.detune.value = 4;
      g2.gain.value = 0.4;
      o.connect(lp);
      o2.connect(g2).connect(lp);
      lp.connect(g).connect(this.leadBus);
      for (const n of [o, o2]) { n.start(t); n.stop(t + dur + 0.15); }
    },

    bassVoice(freq, t, dur, vol) {
      const c = this.ctx;
      const o = c.createOscillator();
      const o2 = c.createOscillator();
      const o2g = c.createGain();
      const g = c.createGain();
      const lp = c.createBiquadFilter();
      lp.type = 'lowpass';
      lp.frequency.value = 320;
      lp.Q.value = 0.5;
      o.type = 'triangle';
      o.frequency.value = freq;
      o2.type = 'sawtooth';
      o2.frequency.value = freq / 2;
      o2g.gain.value = 0.22;
      g.gain.setValueAtTime(0.0001, t);
      g.gain.exponentialRampToValueAtTime(Math.max(0.0002, vol), t + 0.018);
      g.gain.setValueAtTime(vol * 0.85, t + dur * 0.6);
      g.gain.exponentialRampToValueAtTime(0.0001, t + dur);
      o.connect(lp);
      o2.connect(o2g).connect(lp);
      lp.connect(g).connect(this.bassBus);
      o.start(t); o2.start(t);
      o.stop(t + dur + 0.06); o2.stop(t + dur + 0.06);
    },

    dum(t, vol) {
      const c = this.ctx;
      const o = c.createOscillator();
      const g = c.createGain();
      o.type = 'sine';
      o.frequency.setValueAtTime(105, t);
      o.frequency.exponentialRampToValueAtTime(46, t + 0.2);
      g.gain.setValueAtTime(Math.max(0.0002, vol), t);
      g.gain.exponentialRampToValueAtTime(0.001, t + 0.32);
      o.connect(g).connect(this.drumBus);
      o.start(t); o.stop(t + 0.34);
      // soft skin thump
      const s = c.createBufferSource();
      const f = c.createBiquadFilter();
      const ng = c.createGain();
      s.buffer = this.noiseBuf;
      f.type = 'lowpass';
      f.frequency.value = 420;
      f.Q.value = 0.6;
      ng.gain.setValueAtTime(vol * 0.18, t);
      ng.gain.exponentialRampToValueAtTime(0.001, t + 0.07);
      s.connect(f).connect(ng).connect(this.drumBus);
      s.start(t); s.stop(t + 0.09);
    },

    tek(t, vol) {
      const c = this.ctx;
      const s = c.createBufferSource();
      const f = c.createBiquadFilter();
      const g = c.createGain();
      s.buffer = this.noiseBuf;
      s.loop = true;
      f.type = 'bandpass';
      f.frequency.value = 1800;
      f.Q.value = 1.2;
      g.gain.setValueAtTime(Math.max(0.0002, vol), t);
      g.gain.exponentialRampToValueAtTime(0.001, t + 0.1);
      s.connect(f).connect(g).connect(this.drumBus);
      s.start(t); s.stop(t + 0.12);
      const o = c.createOscillator();
      const og = c.createGain();
      o.type = 'triangle';
      o.frequency.setValueAtTime(210, t);
      o.frequency.exponentialRampToValueAtTime(160, t + 0.055);
      og.gain.setValueAtTime(vol * 0.55, t);
      og.gain.exponentialRampToValueAtTime(0.001, t + 0.075);
      o.connect(og).connect(this.drumBus);
      o.start(t); o.stop(t + 0.09);
    },

    frame(t, vol) {
      const c = this.ctx;
      const s = c.createBufferSource();
      const f = c.createBiquadFilter();
      const g = c.createGain();
      s.buffer = this.noiseBuf;
      s.loop = true;
      f.type = 'bandpass';
      f.frequency.value = 900;
      f.Q.value = 0.7;
      g.gain.setValueAtTime(vol, t);
      g.gain.exponentialRampToValueAtTime(0.001, t + 0.085);
      s.connect(f).connect(g).connect(this.drumBus);
      s.start(t); s.stop(t + 0.1);
    },

    shaker(t, vol) {
      const c = this.ctx;
      const s = c.createBufferSource();
      const f = c.createBiquadFilter();
      const g = c.createGain();
      s.buffer = this.noiseBuf;
      s.loop = true;
      f.type = 'bandpass';
      f.frequency.value = 4200;
      f.Q.value = 1.2;
      g.gain.setValueAtTime(0.0001, t);
      g.gain.linearRampToValueAtTime(vol, t + 0.018);
      g.gain.exponentialRampToValueAtTime(0.001, t + 0.08);
      s.connect(f).connect(g).connect(this.drumBus);
      s.start(t); s.stop(t + 0.1);
    },

    hat(t, vol, open = false) {
      const c = this.ctx;
      const s = c.createBufferSource();
      const f = c.createBiquadFilter();
      const g = c.createGain();
      s.buffer = this.noiseBuf;
      s.loop = true;
      f.type = 'highpass';
      f.frequency.value = 6000;
      f.Q.value = 0.6;
      const len = open ? 0.14 : 0.04;
      g.gain.setValueAtTime(Math.max(0.0002, vol), t);
      g.gain.exponentialRampToValueAtTime(0.001, t + len);
      s.connect(f).connect(g).connect(this.drumBus);
      s.start(t); s.stop(t + len + 0.02);
    },

    taiko(t, vol) {
      const c = this.ctx;
      const o = c.createOscillator();
      const g = c.createGain();
      o.type = 'sine';
      o.frequency.setValueAtTime(92, t);
      o.frequency.exponentialRampToValueAtTime(45, t + 0.28);
      g.gain.setValueAtTime(Math.max(0.0002, vol), t);
      g.gain.exponentialRampToValueAtTime(0.001, t + 0.42);
      o.connect(g).connect(this.drumBus);
      o.start(t); o.stop(t + 0.45);
      this.hat(t, vol * 0.16, true);
    },

    rim(t, vol) {
      const c = this.ctx;
      const o = c.createOscillator();
      const g = c.createGain();
      o.type = 'triangle';
      o.frequency.value = 760;
      g.gain.setValueAtTime(Math.max(0.0002, vol), t);
      g.gain.exponentialRampToValueAtTime(0.001, t + 0.035);
      o.connect(g).connect(this.drumBus);
      o.start(t); o.stop(t + 0.04);
    },

    crash(t, vol) {
      const c = this.ctx;
      const s = c.createBufferSource();
      const f = c.createBiquadFilter();
      const g = c.createGain();
      s.buffer = this.noiseBuf;
      s.loop = true;
      f.type = 'highpass';
      f.frequency.value = 3600;
      f.Q.value = 0.5;
      g.gain.setValueAtTime(Math.max(0.0002, vol), t);
      g.gain.exponentialRampToValueAtTime(0.001, t + 1.0);
      s.connect(f).connect(g).connect(this.drumBus);
      s.start(t); s.stop(t + 1.05);
    },

    // ---- sequencer --------------------------------------------------------

    playStep(t) {
      const m = MOODS[this.now] || MOODS.lobby;
      const beat = this.stepDur();
      const s = this.step % 16;
      const bar = Math.floor(this.step / 16);
      const barInPhrase = bar % 8;
      const phrase = Math.floor(bar / 8);
      const chord = m.prog[barInPhrase % m.prog.length];
      const [off, quality] = chord;
      const root = m.root + off;
      const intervals = QUAL[quality] || QUAL.min;
      const scale = SCALES[m.scale] || SCALES.egyptian;
      const L = m.layers;
      const heat = ['victory', 'defeat'].includes(this.now) ? 0 : this.heat;
      const volScale = 0.86 + heat * 0.18;

      if (barInPhrase === 0 && s === 0) {
        this.phrase = phrase;
        this.phraseNotes = this.buildPhrase(m, phrase);
        this.notes = {};
        for (const n of this.phraseNotes) this.notes[n.s] = n;
      }
      const absStep = barInPhrase * 16 + s;

      // pad + strings (once per bar)
      if (s === 0) {
        const dur = beat * 16;
        const notes = quality.endsWith('7') ? intervals : intervals.slice(0, 3);
        notes.forEach((iv, i) => {
          this.padVoice(mtof(root + 12 + iv), t, dur, 0.05 * L.pad * (i === 0 ? 1 : 0.68), 'triangle');
        });
        if (L.strings > 0) {
          const strVol = L.strings * (barInPhrase < 4 ? 0.72 : 1);
          intervals.slice(0, 3).forEach((iv) => this.strings(mtof(root + 12 + iv), t, dur, 0.026 * strVol));
        }
        if (L.choir > 0) {
          this.padVoice(mtof(root + 24 + intervals[intervals.length - 1]), t, dur * 0.95, 0.022 * L.choir, 'triangle');
        }
      }

      // light swing on rhythmic instruments only
      const swing = (s % 2 === 1 ? m.swing * 0.4 : 0) * beat;
      const pt = t + swing;

      // bass
      const b = m.bass[s];
      if (b !== null && b !== undefined && L.bass > 0) {
        this.bassVoice(mtof(root - 12 + b), t, beat * (s % 8 === 2 ? 1.6 : 1.1), 0.19 * L.bass * volScale);
      }

      // oud arpeggio: pattern changes per phrase, notes vary with the chord
      const arp = m.arps[(phrase + barInPhrase) % m.arps.length] || m.arps[0];
      const a = arp[s];
      if (a !== null && a !== undefined && L.oud > 0) {
        const chordTones = [];
        for (let o = 0; o < 3; o++) {
          for (const iv of intervals.slice(0, 3)) chordTones.push(m.root + 24 + iv + o * 12);
        }
        const note = chordTones[a % chordTones.length];
        const accent = s % 4 === 0 ? 1.12 : 0.78;
        this.oud(mtof(note), pt, Math.min(0.48, beat * 2.5), 0.065 * L.oud * accent * (0.9 + heat * 0.2));
        if (heat > 0.6 && s % 8 === 0) this.oud(mtof(note + 12), pt, beat * 1.7, 0.032 * L.oud);
      }

      // lead: ney carries the composed phrase; power moods add soft brass an octave below
      const n = this.notes[absStep];
      if (n) {
        const deg = n.deg;
        const oct = scale[((deg % scale.length) + scale.length) % scale.length] + 12 * Math.floor(deg / scale.length);
        const note = root + 12 + oct;
        const dur = Math.min(1.8, beat * Math.max(2, n.len) * 0.95);
        if (L.ney > 0) this.ney(mtof(note), pt, dur, 0.085 * L.ney * n.vol * volScale);
        if (L.brass > 0 && barInPhrase >= 2) {
          this.brass(mtof(note - 12), pt, dur * 0.8, 0.05 * L.brass * n.vol * (0.8 + heat * 0.2));
        }
        if (barInPhrase >= 6 && n.len >= 4) this.oud(mtof(note + 12), pt + beat * 2, beat * 3, 0.04 * L.oud);
      }

      // percussion
      const dm = L.drums * (0.84 + heat * 0.24);
      if (m.dum?.[s] && L.drums > 0) this.dum(pt, 0.34 * m.dum[s] * dm);
      if (m.tek?.[s] && L.drums > 0) this.tek(pt, 0.13 * m.tek[s] * dm);
      if (m.frame?.[s] && L.drums > 0) this.frame(pt, 0.075 * m.frame[s] * dm);
      if (m.shaker?.[s] && L.drums > 0) this.shaker(pt, 0.028 * m.shaker[s] * dm);
      if (m.hat?.[s] && L.drums > 0) this.hat(pt, 0.028 * m.hat[s] * dm, s === 14);
      if (m.rim?.[s] && L.drums > 0) this.rim(pt, 0.055 * m.rim[s] * dm);
      if (m.taiko?.[s] && L.taiko > 0) this.taiko(pt, 0.19 * m.taiko[s] * L.taiko * (0.85 + heat * 0.18));
      if (m.crash?.[s] && L.drums > 0) this.crash(pt, 0.065 * m.crash[s] * dm);

      // simple fill at the end of every phrase, scaled to the mood
      if (barInPhrase === 7 && s >= 13 && L.drums > 0.2) {
        const fill = [0.55, 0.75, 0.95][s - 13] || 0.6;
        this.tek(pt, 0.12 * fill * dm);
        if (s === 15) this.dum(t, 0.22 * dm);
      }
      // soft phrase pickup
      if (barInPhrase === 0 && s === 0 && phrase > 0) {
        if (L.taiko > 0) this.taiko(t, 0.2 * L.taiko);
        if (L.drums > 0.35) this.crash(t, 0.045);
      }
      // desert-wind swell in quiet moods: soft band-limited noise once per phrase
      if (barInPhrase === 0 && s === 8 && !['power', 'danger', 'victory'].includes(this.now)) {
        const c = this.ctx;
        const src = c.createBufferSource();
        const f = c.createBiquadFilter();
        const g = c.createGain();
        src.buffer = this.noiseBuf;
        src.loop = true;
        f.type = 'bandpass';
        f.frequency.value = 650;
        f.Q.value = 0.5;
        g.gain.setValueAtTime(0.0001, t);
        g.gain.linearRampToValueAtTime(0.012, t + beat * 8);
        g.gain.exponentialRampToValueAtTime(0.0001, t + beat * 24);
        src.connect(f).connect(g).connect(this.reverb);
        src.start(t);
        src.stop(t + beat * 26);
      }
    },

    moodKey() { return this.want; },
  };

  window.DMMusic = Music;

  // ---- bridge to SoundManager --------------------------------------------

  const MOOD_FOR_PAGE = {
    lobby: 'lobby', 'deck-builder': 'deck', deck: 'deck', shop: 'shop', learn: 'learn',
    duel: 'calm', victory: 'victory', defeat: 'defeat',
  };
  const FIXED = new Set(['lobby', 'deck', 'shop', 'learn', 'victory', 'defeat']);

  Object.assign(SoundManager.prototype, {
    playMusic(name) {
      const mood = MOOD_FOR_PAGE[name] || 'lobby';
      Music.set(mood, FIXED.has(mood) ? 0 : Music.heat);
      this._updateMusicBtn?.();
    },
    stopMusic() { this.stopBackgroundMusic(); },
    startBackgroundMusic() {
      if (!this.enabled || this.muted || !this.bgMusicEnabled) return;
      const ctx = this.ensureAudioContext();
      if (!ctx) return;
      ctx.resume?.()?.catch?.(() => {});
      Music.start(ctx, this.musicGain);
      this.bgMusicStarted = true;
      this._updateMusicBtn();
    },
    stopBackgroundMusic() { Music.stop(); this.bgMusicStarted = false; this._updateMusicBtn(); },
    toggleBackgroundMusic() {
      this.bgMusicEnabled = !this.bgMusicEnabled;
      this.savePreferences?.();
      if (this.bgMusicEnabled) this.startBackgroundMusic(); else this.stopBackgroundMusic();
      this.app?.ui?.showToast('info', this.app?.i18n?.t(this.bgMusicEnabled ? 'music.on' : 'music.off'));
    },
    duelMood(s) {
      const count = (p) => [...(p.field?.monsterZones || []), ...(p.field?.extraMonsterZones || [])]
        .filter((c) => Number(c?.instanceId) > 0).length;
      const me = s.player, opp = s.opponent;
      const score = Math.max(-1, Math.min(1, (me.lifePoints - opp.lifePoints) / 6000 + (count(me) - count(opp)) * 0.15));
      const mood = score > (Music.want === 'power' ? 0.1 : 0.25) ? 'power'
        : score < (Music.want === 'danger' ? -0.1 : -0.25) || me.lifePoints <= 2000 ? 'danger' : 'calm';
      Music.set(mood, Math.abs(score));
    },
  });
})();

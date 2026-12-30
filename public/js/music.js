// Adaptive soundtrack — composed and synthesised live with the Web Audio API.
// Original music (no files, no downloads, no copyright). Every mood is a small arrangement:
// pad + bass + arpeggio + lead hook + drums, with reverb, a tempo-synced delay and a
// filter that opens as the duel gets more intense.
//
// Reusable technique notes live in /skills/web-audio-music/SKILL.md
(() => {
  const midiToHz = (m) => 440 * 2 ** ((m - 69) / 12);

  // chord qualities -> semitone intervals from the root
  const QUAL = {
    maj: [0, 4, 7], min: [0, 3, 7], maj7: [0, 4, 7, 11], min7: [0, 3, 7, 10],
    sus2: [0, 2, 7], sus4: [0, 5, 7], add9: [0, 4, 7, 14], dim: [0, 3, 6],
  };
  const SCALES = {
    minor: [0, 2, 3, 5, 7, 8, 10],
    major: [0, 2, 4, 5, 7, 9, 11],
    dorian: [0, 2, 3, 5, 7, 9, 10],
    phrygian: [0, 1, 3, 5, 7, 8, 10],
    harmonicMinor: [0, 2, 3, 5, 7, 8, 11],
  };

  // 16-step patterns. In arp/lead/bass arrays, null = rest.
  // Bass offsets are semitones from the bar root. Arp/lead entries are scale-degree steps from the root.
  const K = (steps) => steps.split(' ').map((v) => v === '.' ? null : Number(v));
  const H = (s) => s.split(' ').map((c) => (c === '1' ? 1 : c === '2' ? 0.6 : 0)); // hit strengths

  const MOODS = {
    // ---- menus ----
    lobby: {
      bpm: 84, scale: 'minor', cut: 1500, heatCut: 500, swing: 0.12, oct: 24,
      prog: [[50, 'min'], [46, 'maj'], [53, 'maj'], [48, 'maj']],
      pad: 0.055, padShape: 'sawtooth', arpVol: 0.05, leadVol: 0.045, bassVol: 0.2, drum: 0.45,
      arp: K('0 2 1 3 . 2 4 2 0 2 1 3 4 . 2 1'),
      leadA: K('. . 4 . 3 . 2 . 4 . 5 . 4 3 2 .'),
      leadB: K('. 4 . 5 4 . 3 . 2 . 4 3 2 . 0 .'),
      bass: K('0 . . 0 . . 7 . 0 . 12 . 7 . 10 .'),
      kick: H('1 . . . . . 1 . . . . . . . . .'),
      snare: H('. . . . . . . . . 2 . . . . . .'),
      hat: H('. . 1 . . . 1 . . . 1 . . . 1 .'),
      taiko: H('1 . . . . . . . . . . . 1 . . .'),
    },
    deck: {
      bpm: 96, scale: 'major', cut: 1700, heatCut: 400, swing: 0.16, oct: 24,
      prog: [[55, 'maj7'], [52, 'min7'], [48, 'maj7'], [50, 'sus4']],
      pad: 0.05, padShape: 'triangle', arpVol: 0.055, leadVol: 0.035, bassVol: 0.18, drum: 0.55,
      arp: K('0 . 2 3 . 2 4 . 0 . 2 3 4 . 2 .'),
      leadA: K('. . . 4 . . 3 . . 2 . . 3 . 4 .'),
      leadB: K('4 . . 3 . 2 . . 4 . . 3 . 2 . .'),
      bass: K('0 . 0 . 7 . 0 . 0 . 12 . 7 . 0 .'),
      kick: H('1 . . . . . . . 1 . . . . . . .'),
      snare: H('. . . . 2 . . . . . . . 2 . . .'),
      hat: H('1 . 1 . 1 . 1 . 1 . 1 . 1 . 1 .'),
      rim: H('. . . 1 . . . . . . . 1 . . . .'),
    },
    shop: {
      bpm: 104, scale: 'major', cut: 2100, heatCut: 300, swing: 0.24, oct: 24,
      prog: [[57, 'maj'], [54, 'min7'], [50, 'maj'], [52, 'add9']],
      pad: 0.04, padShape: 'triangle', arpVol: 0.06, leadVol: 0.045, bassVol: 0.2, drum: 0.7,
      arp: K('0 1 2 3 2 1 0 2 1 2 3 4 3 2 1 0'),
      leadA: K('2 . 3 4 . 3 . 2 . 1 2 . 4 . 3 .'),
      leadB: K('4 . 3 . 2 3 4 . 5 . 4 3 2 . . .'),
      bass: K('0 . 7 . 0 . 12 . 0 . 7 . 10 . 7 .'),
      kick: H('1 . . . . . 1 . 1 . . . . . . .'),
      snare: H('. . . . 2 . . . . . . 1 2 . . .'),
      hat: H('1 . 1 1 . 1 1 . 1 . 1 1 . 1 1 .'),
      shaker: H('. 1 . 1 . 1 . 1 . 1 . 1 . 1 . 1'),
    },
    learn: {
      bpm: 80, scale: 'major', cut: 1400, heatCut: 300, swing: 0.1, oct: 24,
      prog: [[53, 'maj7'], [48, 'maj'], [50, 'min7'], [46, 'add9']],
      pad: 0.06, padShape: 'triangle', arpVol: 0.045, leadVol: 0.04, bassVol: 0.16, drum: 0.2,
      arp: K('0 . 2 . 3 . 2 . 4 . 2 . 3 . 1 .'),
      leadA: K('. . 3 . 4 . . 3 . 2 . 3 . . . .'),
      leadB: K('. 2 . 3 . 4 . 3 . 2 . 1 . . 0 .'),
      bass: K('0 . . . 7 . . . 0 . . . 12 . 7 .'),
      kick: H('1 . . . . . . . . . . . 1 . . .'),
      hat: H('. . 1 . . . 1 . . . 1 . . . 1 .'),
    },

    // ---- duel ----
    calm: {
      bpm: 96, scale: 'minor', cut: 1300, heatCut: 900, swing: 0.1, oct: 24,
      prog: [[57, 'min'], [53, 'maj'], [50, 'min'], [52, 'maj']],
      pad: 0.05, padShape: 'sawtooth', arpVol: 0.05, leadVol: 0.035, bassVol: 0.22, drum: 0.65,
      arp: K('0 2 1 3 2 4 3 2 0 2 1 3 4 3 2 1'),
      leadA: K('. . . 4 . . 3 . 2 . . 4 . 3 . .'),
      leadB: K('4 . . 5 4 . 3 . . 2 . . 4 3 2 .'),
      bass: K('0 . 0 0 . . 7 . 0 . 0 0 . . 10 .'),
      kick: H('1 . . . . . 1 . . . . . 1 . . .'),
      snare: H('. . . . 2 . . . . . . . 2 . . 1'),
      hat: H('1 . 1 . 1 . 1 . 1 . 1 . 1 . 1 1'),
      taiko: H('1 . . . . . . . . . . . 1 . . .'),
    },
    power: {
      bpm: 132, scale: 'minor', cut: 3100, heatCut: 900, swing: 0.04, oct: 24,
      prog: [[52, 'min'], [48, 'maj'], [55, 'maj'], [50, 'maj']],
      pad: 0.055, padShape: 'sawtooth', arpVol: 0.055, leadVol: 0.05, bassVol: 0.26, drum: 1,
      arp: K('0 2 1 3 2 4 3 2 0 2 1 3 4 3 2 4'),
      leadA: K('4 . 5 . 4 3 2 . 4 . 5 . 7 5 4 .'),
      leadB: K('7 . 5 4 . 5 . 4 2 . 4 3 2 . 0 .'),
      bass: K('0 0 . 0 0 . 0 0 0 0 . 0 7 . 12 .'),
      kick: H('1 . . 1 . . 1 . 1 . . 1 . . 1 .'),
      snare: H('. . . . 2 . . 1 . . . . 2 . . 1'),
      hat: H('1 . 1 . 1 . 1 . 1 . 1 . 1 . 1 .'),
      taiko: H('1 . . . 1 . . . 1 . . . 1 . 1 .'),
      crash: H('1 . . . . . . . . . . . . . . .'),
    },
    danger: {
      bpm: 116, scale: 'phrygian', cut: 950, heatCut: 1100, swing: 0.05, oct: 12,
      prog: [[48, 'min'], [44, 'maj'], [53, 'min'], [55, 'maj']],
      pad: 0.065, padShape: 'sawtooth', arpVol: 0.045, leadVol: 0.04, bassVol: 0.27, drum: 0.95,
      arp: K('0 1 0 2 1 3 2 1 0 1 0 2 3 2 1 0'),
      leadA: K('. 1 . 2 1 . 0 . . 1 . 2 3 2 1 .'),
      leadB: K('. . 3 2 1 . 2 . . 1 . 2 1 0 . .'),
      bass: K('0 . 0 . 1 . 0 . 0 . 0 . 1 . 5 .'),
      kick: H('1 . . 1 . . 1 . 1 . 1 . . . 1 .'),
      snare: H('. . . . 2 . . . . . 1 . 2 . . 2'),
      hat: H('1 1 . 1 1 . 1 1 1 . 1 1 . 1 1 .'),
      taiko: H('1 . . . . . 1 . . . . . 1 . . .'),
    },
    victory: {
      bpm: 126, scale: 'major', cut: 4200, heatCut: 600, swing: 0, oct: 24,
      prog: [[48, 'maj'], [53, 'maj'], [55, 'maj'], [48, 'maj']],
      pad: 0.06, padShape: 'sawtooth', arpVol: 0.06, leadVol: 0.06, bassVol: 0.24, drum: 0.9,
      arp: K('0 1 2 3 4 3 2 1 0 1 2 3 4 5 4 3'),
      leadA: K('4 7 . 5 4 5 . 7 4 7 . 9 7 5 4 .'),
      leadB: K('7 9 7 5 4 5 7 . 9 7 5 4 5 7 . .'),
      bass: K('0 0 . 0 0 . 7 . 0 0 . 0 7 . 12 .'),
      kick: H('1 . . 1 . . 1 . 1 . . 1 . . 1 .'),
      snare: H('. . . . 2 . . . . . . . 2 . . 1'),
      hat: H('1 . 1 . 1 . 1 . 1 . 1 . 1 . 1 1'),
      crash: H('1 . . . . . . . 1 . . . . . . .'),
    },
    defeat: {
      bpm: 66, scale: 'minor', cut: 750, heatCut: 0, swing: 0.08, oct: 12,
      prog: [[50, 'min'], [46, 'maj7'], [43, 'min'], [45, 'maj']],
      pad: 0.075, padShape: 'triangle', arpVol: 0.035, leadVol: 0.04, bassVol: 0.18, drum: 0.12,
      arp: K('0 . . 2 . . 1 . . . 0 . . . . .'),
      leadA: K('. . 4 . . 3 . . 2 . . 1 . . . .'),
      leadB: K('. . . 3 . . 2 . . 1 . . 0 . . .'),
      bass: K('0 . . . . . . . 0 . . . 7 . . .'),
      kick: H('1 . . . . . . . . . . . . . . .'),
      hat: H('. . . . 1 . . . . . . . 1 . . .'),
    },
  };

  const Music = {
    want: 'lobby', now: 'lobby', heat: 0, bpm: 84, step: 0, bar: 0,
    playing: false, timer: null, nextTime: 0, ctx: null,

    init(ctx, dest) {
      this.ctx = ctx;
      const c = ctx;

      this.out = c.createGain();            // master music volume (owned by SoundManager)
      this.out.connect(dest);

      // gentle bus compression so layers never clip
      this.comp = c.createDynamicsCompressor();
      this.comp.threshold.value = -16; this.comp.knee.value = 18; this.comp.ratio.value = 5;
      this.comp.attack.value = 0.006; this.comp.release.value = 0.22;
      this.comp.connect(this.out);

      this.dry = c.createGain(); this.dry.gain.value = 0.9; this.dry.connect(this.comp);

      // reverb: short generated impulse response
      this.reverb = c.createConvolver();
      this.reverb.buffer = this.makeImpulse(2.4, 2.6);
      this.revGain = c.createGain(); this.revGain.gain.value = 0.38;
      this.reverb.connect(this.revGain).connect(this.comp);

      // tempo-synced feedback delay for arps and lead
      this.delay = c.createDelay(1.2);
      this.delay.delayTime.value = 0.36;
      this.delayFilter = c.createBiquadFilter(); this.delayFilter.type = 'lowpass'; this.delayFilter.frequency.value = 2400;
      this.delayFb = c.createGain(); this.delayFb.gain.value = 0.32;
      this.delayMix = c.createGain(); this.delayMix.gain.value = 0.26;
      this.delay.connect(this.delayFilter).connect(this.delayFb).connect(this.delay);
      this.delayFilter.connect(this.delayMix).connect(this.comp);

      // instrument buses
      this.padBus = c.createGain(); this.padBus.gain.value = 0.9;
      this.padFilter = c.createBiquadFilter(); this.padFilter.type = 'lowpass'; this.padFilter.frequency.value = 1500; this.padFilter.Q.value = 0.6;
      this.padBus.connect(this.padFilter);
      this.padFilter.connect(this.comp);
      this.padFilter.connect(this.reverb);

      this.arpBus = c.createGain(); this.arpBus.gain.value = 1;
      this.arpFilter = c.createBiquadFilter(); this.arpFilter.type = 'lowpass'; this.arpFilter.frequency.value = 3000;
      this.arpBus.connect(this.arpFilter).connect(this.dry);
      this.arpFilter.connect(this.delay);
      this.arpFilter.connect(this.reverb);

      this.leadBus = c.createGain(); this.leadBus.gain.value = 1;
      this.leadBus.connect(this.dry);
      this.leadBus.connect(this.delay);
      this.leadBus.connect(this.reverb);

      this.bassBus = c.createGain(); this.bassBus.gain.value = 1;
      this.bassBus.connect(this.comp);

      this.drumBus = c.createGain(); this.drumBus.gain.value = 1;
      this.drumBus.connect(this.comp);
      this.drumBus.connect(this.reverb);

      // shared noise buffer
      this.noiseBuf = c.createBuffer(1, c.sampleRate, c.sampleRate);
      const d = this.noiseBuf.getChannelData(0);
      for (let i = 0; i < d.length; i++) d[i] = Math.random() * 2 - 1;

      // resume after a user gesture; pause when the tab is hidden
      for (const ev of ['pointerup', 'click', 'keydown', 'touchstart']) {
        document.addEventListener(ev, () => {
          if (this.playing && c.state === 'suspended' && !document.hidden) c.resume().catch(() => {});
        }, { passive: true });
      }
      document.addEventListener('visibilitychange', () => {
        if (!this.playing) return;
        if (document.hidden) c.suspend().catch(() => {});
        else c.resume().catch(() => {});
      });
    },

    // stereo decaying-noise impulse for the convolver
    makeImpulse(seconds, decay) {
      const c = this.ctx;
      const len = Math.floor(c.sampleRate * seconds);
      const buf = c.createBuffer(2, len, c.sampleRate);
      for (let ch = 0; ch < 2; ch++) {
        const data = buf.getChannelData(ch);
        for (let i = 0; i < len; i++) {
          const t = i / len;
          data[i] = (Math.random() * 2 - 1) * Math.pow(1 - t, decay) * (1 - 0.3 * t);
        }
      }
      return buf;
    },

    start(ctx, dest) {
      if (!this.ctx) this.init(ctx, dest);
      this.out.gain.cancelScheduledValues(ctx.currentTime);
      this.out.gain.setTargetAtTime(1, ctx.currentTime, 0.5);
      this.playing = true;
      if (this.timer) return;
      this.nextTime = ctx.currentTime + 0.08;
      this.step = 0; this.bar = 0; this.now = this.want;
      this.applyMood(this.now, true);
      this.timer = setInterval(() => this.tick(), 60);
    },

    stop() {
      this.playing = false;
      clearInterval(this.timer); this.timer = null;
      if (!this.ctx) return;
      this.out.gain.setTargetAtTime(0, this.ctx.currentTime, 0.25);
    },

    set(mood, heat = 0) {
      if (!MOODS[mood]) mood = 'lobby';
      const changed = mood !== this.want;
      this.want = mood;
      this.heat = Math.max(0, Math.min(1, heat || 0));
      if (!this.playing || !this.ctx) return;
      const m = MOODS[this.want];
      const t = this.ctx.currentTime;
      // filter and energy sweep immediately; harmony and drums swap on the next bar line
      const cut = m.cut + this.heat * (m.heatCut || 0);
      this.padFilter.frequency.setTargetAtTime(cut, t, 1.4);
      this.arpFilter.frequency.setTargetAtTime(Math.min(9000, cut * 2.2 + this.heat * 1500), t, 1.0);
      if (changed) {
        // big changes (victory / defeat) restart at once; UI changes wait for the bar line
        const instant = ['victory', 'defeat'].includes(mood) || ['victory', 'defeat'].includes(this.now);
        if (instant) this.swapMood(mood);
        else this.pendingMood = mood;
      }
    },

    swapMood(mood) {
      this.now = mood;
      this.applyMood(mood, true);
      this.bar = 0;
    },

    applyMood(mood, reset) {
      const m = MOODS[mood];
      if (!m || !this.ctx) return;
      const beat = 60 / m.bpm;
      this.delay.delayTime.setTargetAtTime(beat * 0.75, this.ctx.currentTime, 0.3); // dotted eighth
      this.delayFb.gain.value = mood === 'defeat' ? 0.42 : 0.3;
      this.delayMix.gain.value = mood === 'defeat' ? 0.4 : 0.24;
      this.revGain.gain.value = mood === 'power' || mood === 'victory' ? 0.28 : 0.4;
      this.padFilter.frequency.setTargetAtTime(m.cut, this.ctx.currentTime, 0.8);
      if (reset) this.bpm = m.bpm;
    },

    tick() {
      const c = this.ctx;
      if (!c || c.state !== 'running' || !this.playing) return;
      if (this.nextTime < c.currentTime) this.nextTime = c.currentTime + 0.05;
      // look ahead ~180 ms so the beat stays steady even if the main thread is busy
      while (this.nextTime < c.currentTime + 0.18) {
        this.playStep(this.nextTime);
        this.nextTime += this.stepDur();
        this.step++;
        if (this.step % 16 === 0) {
          this.bar++;
          if (this.pendingMood) { this.now = this.pendingMood; this.pendingMood = null; this.bar = 0; this.applyMood(this.now, true); }
        }
      }
    },

    stepDur() {
      const m = MOODS[this.now];
      const bpm = m.bpm + this.heat * (this.now === 'victory' || this.now === 'defeat' ? 0 : 10);
      return 60 / bpm / 4; // one sixteenth note
    },

    // ---- instruments ------------------------------------------------------

    // warm detuned pad: two oscillators + slow filter envelope
    padVoice(freq, t, dur, vol, shape) {
      const c = this.ctx, g = c.createGain();
      g.gain.setValueAtTime(0.0001, t);
      g.gain.linearRampToValueAtTime(vol, t + Math.min(0.8, dur * 0.35));
      g.gain.setValueAtTime(vol, t + dur * 0.7);
      g.gain.exponentialRampToValueAtTime(0.0001, t + dur + 0.5);
      for (const det of [-7, 6]) {
        const o = c.createOscillator();
        o.type = shape; o.frequency.value = freq; o.detune.value = det;
        o.connect(g); o.start(t); o.stop(t + dur + 0.6);
      }
      g.connect(this.padBus);
    },

    pluck(freq, t, dur, vol, type, dest) {
      const c = this.ctx, o = c.createOscillator(), o2 = c.createOscillator(), g = c.createGain();
      o.type = type; o.frequency.value = freq;
      o2.type = 'sine'; o2.frequency.value = freq * 2;
      g.gain.setValueAtTime(0.0001, t);
      g.gain.exponentialRampToValueAtTime(vol, t + 0.008);
      g.gain.exponentialRampToValueAtTime(0.0001, t + dur);
      o.connect(g); o2.connect(g);
      g.connect(dest);
      o.start(t); o2.start(t); o.stop(t + dur + 0.05); o2.stop(t + dur + 0.05);
    },

    bassVoice(freq, t, dur, vol) {
      const c = this.ctx, o = c.createOscillator(), o2 = c.createOscillator(), g = c.createGain();
      o.type = 'triangle'; o.frequency.value = freq;
      o2.type = 'sine'; o2.frequency.value = freq / 2;
      g.gain.setValueAtTime(0.0001, t);
      g.gain.exponentialRampToValueAtTime(vol, t + 0.015);
      g.gain.setValueAtTime(vol * 0.85, t + dur * 0.6);
      g.gain.exponentialRampToValueAtTime(0.0001, t + dur);
      o.connect(g); o2.connect(g); g.connect(this.bassBus);
      o.start(t); o2.start(t); o.stop(t + dur + 0.05); o2.stop(t + dur + 0.05);
    },

    // lead with a short pitch scoop and vibrato — gives the melody a "voice"
    leadVoice(freq, t, dur, vol) {
      const c = this.ctx, o = c.createOscillator(), o2 = c.createOscillator(), g = c.createGain(), lfo = c.createOscillator(), lfoG = c.createGain();
      o.type = 'square'; o.frequency.setValueAtTime(freq * 0.985, t); o.frequency.exponentialRampToValueAtTime(freq, t + 0.04);
      o2.type = 'triangle'; o2.frequency.value = freq;
      lfo.frequency.value = 5.5; lfoG.gain.value = freq * 0.006;
      lfo.connect(lfoG); lfoG.connect(o.frequency); lfoG.connect(o2.frequency);
      const lp = c.createBiquadFilter(); lp.type = 'lowpass'; lp.frequency.value = 2600;
      g.gain.setValueAtTime(0.0001, t);
      g.gain.exponentialRampToValueAtTime(vol, t + 0.02);
      g.gain.exponentialRampToValueAtTime(vol * 0.7, t + dur * 0.6);
      g.gain.exponentialRampToValueAtTime(0.0001, t + dur);
      o.connect(lp); o2.connect(lp); lp.connect(g); g.connect(this.leadBus);
      for (const n of [o, o2, lfo]) { n.start(t); n.stop(t + dur + 0.05); }
    },

    kick(t, vol) {
      const c = this.ctx, o = c.createOscillator(), g = c.createGain();
      o.frequency.setValueAtTime(150, t); o.frequency.exponentialRampToValueAtTime(42, t + 0.16);
      g.gain.setValueAtTime(vol, t); g.gain.exponentialRampToValueAtTime(0.001, t + 0.26);
      o.connect(g).connect(this.drumBus); o.start(t); o.stop(t + 0.28);
    },

    snare(t, vol) {
      const c = this.ctx, s = c.createBufferSource(), f = c.createBiquadFilter(), g = c.createGain();
      s.buffer = this.noiseBuf; f.type = 'bandpass'; f.frequency.value = 1900; f.Q.value = 0.7;
      g.gain.setValueAtTime(vol, t); g.gain.exponentialRampToValueAtTime(0.001, t + 0.16);
      s.connect(f).connect(g).connect(this.drumBus); s.start(t); s.stop(t + 0.18);
      const o = c.createOscillator(), og = c.createGain();
      o.type = 'triangle'; o.frequency.value = 180;
      og.gain.setValueAtTime(vol * 0.5, t); og.gain.exponentialRampToValueAtTime(0.001, t + 0.09);
      o.connect(og).connect(this.drumBus); o.start(t); o.stop(t + 0.1);
    },

    hat(t, vol, open = false) {
      const c = this.ctx, s = c.createBufferSource(), f = c.createBiquadFilter(), g = c.createGain();
      s.buffer = this.noiseBuf; f.type = 'highpass'; f.frequency.value = 7000;
      const len = open ? 0.16 : 0.045;
      g.gain.setValueAtTime(vol, t); g.gain.exponentialRampToValueAtTime(0.001, t + len);
      s.connect(f).connect(g).connect(this.drumBus); s.start(t); s.stop(t + len + 0.02);
    },

    shaker(t, vol) {
      const c = this.ctx, s = c.createBufferSource(), f = c.createBiquadFilter(), g = c.createGain();
      s.buffer = this.noiseBuf; f.type = 'bandpass'; f.frequency.value = 5200; f.Q.value = 1.4;
      g.gain.setValueAtTime(0.0001, t); g.gain.linearRampToValueAtTime(vol, t + 0.02); g.gain.exponentialRampToValueAtTime(0.001, t + 0.09);
      s.connect(f).connect(g).connect(this.drumBus); s.start(t); s.stop(t + 0.1);
    },

    taiko(t, vol) {
      const c = this.ctx, o = c.createOscillator(), g = c.createGain();
      o.type = 'sine'; o.frequency.setValueAtTime(95, t); o.frequency.exponentialRampToValueAtTime(48, t + 0.3);
      g.gain.setValueAtTime(vol, t); g.gain.exponentialRampToValueAtTime(0.001, t + 0.42);
      o.connect(g).connect(this.drumBus); o.start(t); o.stop(t + 0.44);
      this.hat(t, vol * 0.25, true);
    },

    rim(t, vol) {
      const c = this.ctx, o = c.createOscillator(), g = c.createGain();
      o.type = 'square'; o.frequency.value = 820;
      g.gain.setValueAtTime(vol, t); g.gain.exponentialRampToValueAtTime(0.001, t + 0.04);
      o.connect(g).connect(this.drumBus); o.start(t); o.stop(t + 0.05);
    },

    crash(t, vol) {
      const c = this.ctx, s = c.createBufferSource(), f = c.createBiquadFilter(), g = c.createGain();
      s.buffer = this.noiseBuf; f.type = 'highpass'; f.frequency.value = 4200;
      g.gain.setValueAtTime(vol, t); g.gain.exponentialRampToValueAtTime(0.001, t + 1.3);
      s.connect(f).connect(g).connect(this.drumBus); s.start(t); s.stop(t + 1.35);
    },

    // ---- sequencer --------------------------------------------------------

    playStep(t) {
      const m = MOODS[this.now];
      const s = this.step % 16;
      const barInPhrase = this.bar % 4;
      const chord = m.prog[barInPhrase % m.prog.length];
      const [root, quality] = chord;
      const intervals = QUAL[quality] || QUAL.maj;
      const scale = SCALES[m.scale] || SCALES.minor;
      const beat = this.stepDur();
      const heat = this.now === 'victory' || this.now === 'defeat' ? 0 : this.heat;
      const volScale = 0.85 + heat * 0.25;

      // --- pad: sustained chord once per bar (re-voiced on bar 0, 2 for motion)
      if (s === 0) {
        const dur = beat * 16;
        const notes = quality === 'maj7' || quality === 'min7' ? intervals : intervals.slice(0, 3);
        notes.forEach((iv, i) => this.padVoice(midiToHz(root + 12 + iv), t, dur, m.pad * (i === 0 ? 1 : 0.72), m.padShape));
        if (barInPhrase === 3) this.padVoice(midiToHz(root + 12 + 12), t, dur * 0.9, m.pad * 0.45, m.padShape);
      }

      // --- bass
      const b = m.bass[s];
      if (b !== null && b !== undefined) {
        const note = root - 12 + b;
        this.bassVoice(midiToHz(note), t, beat * (s === 6 || s === 14 ? 1.6 : 1.1), m.bassVol * volScale);
      }

      // --- arpeggio
      const a = m.arp[s];
      if (a !== null && a !== undefined) {
        const chordTones = [];
        for (let o = 0; o < 3; o++) for (const iv of intervals.slice(0, 3)) chordTones.push(m.oct + iv + o * 12);
        const note = root + chordTones[a % chordTones.length];
        const accent = s % 4 === 0 ? 1.15 : 0.85;
        this.pluck(midiToHz(note), t, Math.min(0.5, beat * 2.4), m.arpVol * accent * (0.9 + heat * 0.3), 'triangle', this.arpBus);
        if (heat > 0.55 && s % 8 === 0) this.pluck(midiToHz(note + 12), t, beat * 1.6, m.arpVol * 0.5, 'square', this.arpBus);
      }

      // --- lead hook: A/B melody, swaps every two bars
      const lead = (this.bar % 4 < 2 ? m.leadA : m.leadB);
      const l = lead[s];
      if (l !== null && l !== undefined) {
        const oct = scale[l % scale.length] + 12 * Math.floor(l / scale.length);
        const note = root + 12 + oct + (m.oct === 12 ? -12 : 0);
        const dur = Math.min(1.4, beat * (m === MOODS.defeat ? 4 : 2.6));
        this.leadVoice(midiToHz(note), t, dur, m.leadVol * volScale);
      }

      // --- drums
      if (m.kick?.[s]) this.kick(t, 0.5 * m.kick[s] * m.drum * (0.85 + heat * 0.25));
      if (m.snare?.[s]) this.snare(t, 0.24 * m.snare[s] * m.drum);
      if (m.hat?.[s]) this.hat(t, 0.07 * m.hat[s] * m.drum, s === 14 && m.drum > 0.7);
      if (m.shaker?.[s]) this.shaker(t, 0.05 * m.shaker[s] * m.drum);
      if (m.rim?.[s]) this.rim(t, 0.1 * m.rim[s] * m.drum);
      if (m.taiko?.[s]) this.taiko(t, 0.26 * m.taiko[s] * m.drum);
      if (m.crash?.[s]) this.crash(t, 0.14 * m.crash[s] * m.drum);

      // --- variation: fill + added energy every 4th bar when hot
      if (barInPhrase === 3 && s >= 12 && (heat > 0.35 || m.drum >= 0.8)) {
        const fill = [0.7, 0.5, 0.8, 1][s - 12];
        this.snare(t, 0.2 * fill * m.drum);
      }
      if (heat > 0.6 && s === 0 && barInPhrase === 0) this.crash(t, 0.08);
      // counter-arp layer in the second half of each phrase when energy is high
      if (heat > 0.45 && s % 2 === 1 && (m === MOODS.power || m === MOODS.danger)) {
        const note = root + 24 + scale[(s * 3 + barInPhrase) % scale.length];
        this.pluck(midiToHz(note), t, beat, m.arpVol * 0.4, 'square', this.arpBus);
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

  // moods where the heat parameter would sound wrong: force 0
  const FIXED = new Set(['lobby', 'deck', 'shop', 'learn', 'victory', 'defeat']);

  Object.assign(SoundManager.prototype, {
    playMusic(name) {
      const mood = MOOD_FOR_PAGE[name] || 'lobby';
      Music.set(mood, FIXED.has(mood) ? 0 : Music.heat);
      if (this._musicBtnTitle) this._updateMusicBtn?.();
    },
    stopMusic() { if (!this.enabled) this.stopBackgroundMusic(); },
    startBackgroundMusic() {
      if (!this.enabled || this.muted || !this.bgMusicEnabled) return;
      const ctx = this.ensureAudioContext();
      if (!ctx) return;
      ctx.resume?.();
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
      const count = (p) => [...(p.field?.monsterZones || []), ...(p.field?.extraMonsterZones || [])].filter((c) => Number(c?.instanceId) > 0).length;
      const me = s.player, opp = s.opponent;
      const score = Math.max(-1, Math.min(1, (me.lifePoints - opp.lifePoints) / 6000 + (count(me) - count(opp)) * 0.15));
      // hysteresis: it is easier to stay in a mood than to enter it, so the music never flaps
      const mood = score > (Music.want === 'power' ? 0.1 : 0.25) ? 'power'
        : score < (Music.want === 'danger' ? -0.1 : -0.25) || me.lifePoints <= 2000 ? 'danger' : 'calm';
      Music.set(mood, Math.abs(score));
    },
  });
})();

---
name: web-audio-music
description: How the adaptive Web Audio soundtrack and sound effects work in Duel Master, and how to compose or change moods. Use when editing music.js or sound.js.
---

# Web Audio Music Skill

## 1. Architecture

- `public/js/sound.js` owns the `AudioContext`, the master/music/SFX gain buses, preferences
  (`localStorage: yugioh_sound_prefs`) and the SFX recipes.
- `public/js/music.js` owns the **adaptive soundtrack**. It is synthesised live: no audio files, no network requests,
  no copyright issues.
- `SoundManager.playMusic(name)` maps a page/screen to a mood:
  `lobby → lobby`, `deck-builder → deck`, `shop → shop`, `learn → learn`, `duel → calm`;
  `duelMood(state)` then moves between `calm / power / danger` from the score and LP;
  `victory / defeat` are one-shot moods after a duel ends.

## 2. Signal chain

```
oscillators ─► instrument bus ─► dry ─┐
                     │                 ├─► compressor ─► out gain ─► SoundManager.musicGain ─► master ─► speakers
                     ├─► feedback delay┘
                     └─► convolver reverb
```

- **Compressor** keeps layered voices from clipping.
- **Reverb** is a generated stereo noise impulse (`makeImpulse(2.4, 2.6)`).
- **Delay** is tempo-synced (dotted eighth: `60 / bpm * 0.75`), with a lowpass in the feedback loop.
- **Pad filter** frequency opens with `heat` (duel intensity), giving a sense of rising stakes without changing notes.

## 3. Scheduling rules

- Use a look-ahead scheduler: `setInterval(60ms)`, schedule notes until `currentTime + 0.18s`.
  Never schedule with `setTimeout` per note — timers drift and cause audible stutter.
- One step = one sixteenth note (`60 / bpm / 4`), 16 steps per bar, 4 bars per phrase.
- Chord changes, drum accents and melody A/B patterns follow the bar/phrase counters so changes land on the beat.
- Mood changes wait for the next bar line, except `victory` / `defeat` which swap immediately.
- `document.visibilitychange` suspends the context when hidden and resumes when visible.
- Resume a `suspended` context only after a real gesture (`pointerup`, `click`, `keydown`, `touchstart`).

## 4. Composing a mood

A mood is a plain object in `MOODS` (`music.js`):

```js
moodName: {
  bpm, scale,              // scale: minor | major | dorian | phrygian | harmonicMinor
  cut, heatCut,            // pad filter frequency and extra opening at full heat
  prog: [[midiRoot, 'quality'], ...],  // 4-bar progression; qualities: maj min maj7 min7 sus2 sus4 add9 dim
  pad, padShape,           // pad level and oscillator shape
  arpVol, leadVol, bassVol, drum,      // layer levels
  arp:  [16 entries],      // chord-tone index per step (null = rest)
  leadA: [16 entries],     // scale-degree melody, bars 1-2
  leadB: [16 entries],     // melody variation, bars 3-4
  bass: [16 entries],      // semitone offsets from the bar root
  kick/snare/hat/taiko/rim/crash/shaker: [16 entries]  // 1 = hit, 2 = ghost, 0 = rest
}
```

Design tips that make it sound less "beepy":

- **Voice-leading:** keep neighbouring chords within a few semitones of each other (see `calm`: Am–F–Dm–E).
- **Contrast:** each mood needs one identifying element — `power` has driving taiko + octave arps,
  `danger` has a phrygian bass ostinato, `defeat` is slow and sparse with long reverb, `shop` is swung and playful.
- **Space:** leave rests in the lead (`. . .`) so the arp and pad can breathe; silence makes loops feel longer.
- **Variation:** A/B melody plus a 4th-bar drum fill means a phrase repeats without sounding identical.
- **Mix:** bass and kick carry the energy; pad sits lowest; lead only slightly above the arp.

## 5. SFX rules (`sound.js` recipes)

- Each recipe is a function `(ctx, dest)` using `tone()` / `noise()` primitives.
- Keep them short (30–450ms) and throttle identical sounds (built-in 40ms throttle).
- Layer transient noise + pitched tone for physical actions (summon, attack, destroy).
- Route everything through `sfxGain` so `setSfxVolume` works.

## 6. Checklist when changing audio

- [ ] No new network requests (music must work offline).
- [ ] No console errors when `AudioContext` is missing or suspended.
- [ ] Toggle button (`#music-btn`) still updates icon, `aria-pressed` and title.
- [ ] Preferences persist across reloads.
- [ ] `prefers-reduced-motion` does not break audio.
- [ ] Mood changes never click/pop (use `setTargetAtTime`, short fades).
- [ ] Test with `window.DMMusic.set('power', 0.8)` etc. in the console.

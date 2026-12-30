---
name: game-design
description: Game UI/UX rules for Duel Master — feedback loops, card legibility, duel HUD, menus, onboarding and accessibility. Use when designing or reviewing any game screen.
---

# Game Design & Game UI Skill

## 1. Core loop is sacred

A duel player does four things: **read the board → pick a card → pick an action → see the result.**
Every screen must make those four steps faster:

1. **Board first.** During a duel the board owns the screen (`body.in-duel` hides header, footer and bottom nav).
   Only one floating menu button (`.duel-fab`) stays.
2. **Readable cards.** A card must be legible at its smallest rendered size. The classic template
   (`public/js/card-face.js`) draws: title bar → attribute orb → level stars → art window → type line →
   parchment text box → `ATK/DEF` footer. Never remove the name or the ATK/DEF line from a thumbnail.
3. **One tap = one clear result.** Tapping a card opens its details; the "+" button adds it; "−" removes one.
   Do not make a single tap do two different things depending on hidden state.
4. **Result feedback.** Every action answers with at least two channels: visual + sound (or toast).
   Examples: `SoundManager.play('summon')`, damage flash in `duel-fx.js`, toast for API errors.

## 2. Card legibility rules (from the real card game)

- Keep the original template proportions: `59 / 86` aspect ratio, `viewBox="0 0 100 145.76"`.
- Title: left aligned, squeezed with `textLength` when long, never clipped. RTL names keep `direction`.
- Level stars: right-aligned row under the title (do not replace it with a single number badge).
- Art: square-ish window, `preserveAspectRatio="xMidYMid slice"` so the art never stretches.
- Effect text: show it in the details modal and on hover previews at readable size (≥ 12px real pixels).
  Thumbnails may show simplified text lines.
- Special types (Ritual, Fusion, Synchro, Xyz, Link, Pendulum) get a themed aura **behind** the card
  frame, never on top of the text.

## 3. Menus and navigation

- Five top-level destinations only: **Lobby, Deck, Shop, Learn, Profile**. History lives in the user menu
  and on the Profile → Activity tab.
- Navigation must show the current location (`.active` + `aria-current` when available).
- On phones/tablets the bottom bar is the navigation; the top header keeps logo, coins, user, system icons.
- On desktop the top nav is horizontal. On 10-foot TV screens everything is larger (rem ladder) and
  focus states are 3px gold outlines for remote/trackpad navigation.

## 4. Onboarding (Learn page + practice duel)

- Teach **one concept per card**: phases, summoning, battle, chains, deck building.
- Every lesson ends with a quick check (the quiz is already in `learn.js`).
- The first duel should explain what to click; the practice hint bar does this. Never show a modal wall.
- Empty states are part of onboarding: explain why the area is empty and give the next action
  (e.g. "No duels yet → Lobby" button).

## 5. Feedback and polish

- Sounds: short, layered synth recipes in `sound.js`; never louder than the music.
- Toasts: max 4 on screen, duplicates merge, errors stay 8s and can be pinned.
- Loading: only show the loading overlay if an action takes > 250ms (`UI.showLoading` delay).
- Animations must respect `prefers-reduced-motion` (global rule in `variables.css`).

## 6. Accessibility checklist

- [ ] Every interactive element is a real `<button>`/`<a>` or has `role` + `tabindex` + key handling.
- [ ] Tap targets ≥ 44px on touch (`.btn` min-height 2.75rem, touch media query raises it).
- [ ] Contrast: body text on `--color-bg-*` ≥ 4.5:1; muted text is never the only carrier of meaning.
- [ ] Focus rings visible on dark backgrounds (`*:focus-visible`).
- [ ] Dialog = `role="dialog"` + `aria-modal="true"` + Escape closes + focus moves inside.
- [ ] Live regions: toasts `aria-live="polite"`, error toasts `role="alert"`.
- [ ] RTL: test fa and ar; icons with direction meaning (arrows) are flipped.

## 7. Where the code lives

| Concern | File |
| --- | --- |
| Duel board + HUD | `public/js/duel.js`, `public/css/duel.css`, `duel-board.css` |
| Card template | `public/js/card-face.js`, `public/js/cards.js` |
| Lobby / matchmaking | `public/js/lobby.js`, `public/js/match.js` |
| Deck builder | `public/js/deck.js`, `public/css/deck.css` |
| Profile | `public/js/profile.js`, `public/css/polish.css` (section 4) |
| Learn | `public/js/learn.js` |
| Sound / music | `public/js/sound.js`, `public/js/music.js` |

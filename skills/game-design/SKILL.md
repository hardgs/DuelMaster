---
name: game-design
description: Game UI/UX rules for Duel Master — feedback loops, card legibility, duel HUD, lobby, menus, onboarding and accessibility. Use when designing or reviewing any game screen.
---

# Game Design & Game UI Skill

## 1. Core loop is sacred

A duel player does four things: **read the board → pick a card → pick an action → see the result.**
Every screen must make those four steps faster:

1. **Board first.** During a duel the board owns the screen (`body.in-duel` hides header, footer and bottom nav).
   Only one floating menu button (`.duel-fab`) stays.
2. **Readable cards.** A card must be legible at its smallest rendered size. The classic template
   (`public/js/card-face.js`, `public/css/card.css`) is one HTML/CSS component with:
   title bar → attribute orb → level stars / rank / link / pendulum badge → art window → type line →
   parchment text box → `ATK/DEF` footer. Never remove the name or the ATK/DEF line from a thumbnail.
3. **One tap = one clear result.** Tapping a card opens its details; the "+" button adds it; "−" removes one.
   Do not make a single tap do two different things depending on hidden state.
4. **Result feedback.** Every action answers with at least two channels: visual + sound (or toast).
   Examples: `SoundManager.play('summon')`, a `DuelEffects` CSS effect, toast for API errors.

## 2. Card legibility rules (from the real card game)

- Keep the original template proportions: `59 / 86` aspect ratio (`.cf` uses `aspect-ratio: 59 / 86`).
- Rendering is native DOM/CSS (`CardFace.html(full)`): no Canvas, WebGL or SVG card renderer.
  Card art is an `<img>` from `/card-images/cards_cropped/` with `object-fit: cover`.
- `.cf` sets `container-type: inline-size`; type scales with `cqw` so one component works at 50px
  in a grid, in the hand, in a cut-in and in the details modal (`.cf-full`).
- Title: left aligned in LTR (start-aligned in RTL), one line with ellipsis — never pushes the row wider.
- Level stars: right-aligned row under the title (do not replace it with a single number badge).
  Xyz uses a rank badge, Link uses a LINK badge with a mini arrow grid, Pendulum uses a PEND badge.
- Effect text: show it in the details modal and on hover previews at readable size. The card adds
  `.cf-desc-sm` / `.cf-desc-xs` classes when the text is long. Thumbnails may hide the text box.
- Special types (Ritual, Fusion, Synchro, Xyz, Link, Pendulum) get a themed `.cf-aura` **behind** the card
  frame, never on top of the text. In sharp mode, special cards get a slow foil shine; it stops for
  `prefers-reduced-motion` and `html.lite`.

## 3. Duel effects (CSS only)

`DuelEffects` (`public/js/duel-effects.js` + `duel-effects.css`) replaces the old WebGL layer.
It exposes `draw`, `summon`, `set`, `flip`, `attack`, `hit`, `heal`, `destroy`, `banish`, `activate`,
`chain`, `negate`, `ring`, `setMood`, `victory`, `dispose` and `DuelEffects.none()`.
- Animate **transform and opacity** only, and remove each effect node with its timer.
- `prefs.fx === 'off'`, `window.DM_LITE` or reduced motion → `DuelEffects.none()` (no nodes, no timers).
- Keep the board readable: effects never sit over card text for long and never block clicks
  (`pointer-events: none`).

## 4. Menus and navigation

- Five top-level destinations only: **Lobby, Deck, Shop, Learn, Profile**. History lives in the user menu
  and on the Profile → Activity tab.
- Navigation must show the current location (`.active` + `aria-current` when available).
- Lobby has two tabs inside the page: **Play** and **Social**. Play holds matchmaking, rooms, "Enter invite code"
  and "Create Invite". Social holds search, incoming/outgoing requests, online friends and conversations.
  The old floating chat button and GlobalPanel friends/rooms lists are gone; GlobalPanel is the duel log.
- On phones/tablets the bottom bar is the navigation; the top header keeps logo, coins, user, system icons.
- On desktop the top nav is horizontal. On 10-foot TV screens everything is larger (rem ladder) and
  focus states are 3px gold outlines for remote/trackpad navigation.

## 5. Social and onboarding

- Friend states are explicit: **Add friend → Request sent (Cancel) → Incoming (Accept / Decline) → Friends**.
  Show the same state in search results and request lists so a player never wonders what happened.
- Friend requests and messages are persistent; unread counts sit on the Social tab and on each conversation.
- Room invite cards in chat show room status (open / full / started / gone) and never show a password.
  They join the room from the card; players can also type the code in Play.
- Teach **one concept per card** on Learn: phases, summoning, battle, chains, deck building.
- Every lesson ends with a quick check (the quiz is in `learn.js`).
- Empty states are part of onboarding: explain why the area is empty and give the next action
  (e.g. "No friends yet → search a player above", "No duels yet → Lobby" button).

## 6. Feedback and polish

- Sounds: short, layered synth recipes in `sound.js`; never louder than the music.
- Toasts: max 4 on screen, duplicates merge, errors stay 8s and can be pinned.
- Loading: only show the loading overlay if an action takes > 250ms (`UI.showLoading` delay).
- Animations must respect `prefers-reduced-motion` and `html.lite`.

## 7. Accessibility checklist

- [ ] Every interactive element is a real `<button>`/`<a>` or has `role` + `tabindex` + key handling.
- [ ] Tap targets ≥ 44px on touch (`.btn` min-height 2.75rem, touch media query raises it).
- [ ] Contrast: body text on `--color-bg-*` ≥ 4.5:1; muted text is never the only carrier of meaning.
- [ ] Focus rings visible on dark backgrounds (`*:focus-visible`).
- [ ] Dialog = `role="dialog"` + `aria-modal="true"` + Escape closes + focus moves inside.
- [ ] Live regions: toasts `aria-live="polite"`, error toasts `role="alert"`.
- [ ] RTL: test fa and ar; icons with direction meaning (arrows) are flipped; card names align start.

## 8. Where the code lives

| Concern | File |
| --- | --- |
| Duel board + HUD | `public/js/duel.js`, `public/css/duel.css`, `duel-board.css` |
| Duel effects | `public/js/duel-effects.js`, `public/css/duel-effects.css` |
| Card template | `public/js/card-face.js`, `public/css/card.css` |
| Lobby (Play/Social tabs) | `public/js/lobby.js`, `public/css/social.css` |
| Social store + workspace | `public/js/social.js`, `public/js/chat.js`, `public/css/social.css` |
| Social backend | `src/social/service.js`, `src/social/runtime.js`, `src/database/social-schema.js` |
| Deck builder | `public/js/deck.js`, `public/css/deck.css` |
| Profile | `public/js/profile.js`, `public/css/polish.css` (section 4) |
| Learn | `public/js/learn.js` |
| Sound / music | `public/js/sound.js`, `public/js/music.js` |

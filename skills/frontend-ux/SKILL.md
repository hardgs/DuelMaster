---
name: frontend-ux
description: Frontend JavaScript rules for Duel Master — API transport and fallback, auth, routing, state, social store, DOM safety and performance. Use when writing or reviewing client code.
---

# Frontend UX & Code Skill

## 1. Script load order (see `public/index.html`)

`i18n` → `lang-*` → `cards-i18n` → `sound` → `music` → `router` → `state` →
`api` → `auth` → `websocket` → `ui` → `card-face` → `cards` → `deck` → `shop` → `lobby` → `learn` →
`duel-effects` → `duel` → `profile` → `history` → `social` → `chat` → `match` → `app`.

Every module is a plain class or global attached to `window` (no bundler, no framework).
Do not add imports/exports to `public/js/*`. Styles are plain CSS files linked from `index.html`;
bump the `?v=` query string on changed assets so the browser fetches the new version.

## 2. API transport

`API.request()` tries the **WebSocket RPC** first when `app.ws.connected && app.ws.authenticated`.
If the socket is unavailable (proxy blocks `/ws`, offline, reconnecting) it automatically uses
**HTTP `/api/*`** with the same cookie auth:

- Server: `src/server.js` mounts `app.all('/api/*')` → `callApi()` from `src/websocket/rpc.js`.
- The same route table (`src/routes/api.js`) serves both transports — never duplicate route logic.
- HTTP 401 → `tryRefresh()` once → retry the request.
- `showing "Loading..." forever` usually means an `await` never resolved — always handle rejection.

Rules:
- Never call `fetch('/api/...')` directly from a page. Use `app.api.*`.
- Errors are `APIError` with `status` and `message`; show `error.message` in a toast.
- Duels and live room state still need the socket (`[data-live-note]` explains when it is offline).
- Social features work over the same routes. When the socket is offline, `SocialStore` polls
  `/api/social/state` and `/api/social/messages/:id`; when online, the server pushes JSON events
  (`social:request`, `social:friend`, `social:message`, `social:read`, `presence`).

## 3. Auth

- One form: **username + password**. `POST /api/auth/login` signs in; if the account does not exist,
  `loginOrCreate()` creates it with the same credentials (`created: true` in the response).
- Validation: username 3–20 chars `[a-zA-Z0-9_]`, password 8–72 chars.
- Tokens live only in httpOnly cookies. Never store tokens in localStorage.
- `State.setUser()` stores only the public user object for instant UI paint; `/auth/me` verifies the session.
- `body.auth-mode` hides app chrome on the login screen; remove it after login.

## 4. DOM and security

- Escape any server/user text before inserting HTML: use `escapeHtml()` / `textContent`.
  `innerHTML` with `${user.username}` is an XSS bug.
- Prefer delegated listeners on containers for repeated items (cards, lists, notifications, social rows).
- Clean up timers/intervals/listeners on route change if they touch removed DOM.
- Build cards with `new CardFace(card, app.i18n).html(full)` (`public/js/card-face.js` + `card.css`) —
  one DOM template for every screen. Do not add a Canvas, WebGL or SVG renderer.
- Duel effects use `DuelEffects` (`public/js/duel-effects.js` + `duel-effects.css`): CSS transforms and
  opacity only. Respect `prefers-reduced-motion` and `prefs.fx === 'off'` (returns `DuelEffects.none()`).

## 5. Router & pages

- Hash routes: `#lobby #deck #deck/:id #shop #learn #profile #profile/:id #history #duel/:id #replay/:id #login`.
- `#register` is an alias of `#login` now.
- Lobby has two tabs: **Play** (matchmaking, rooms, invite code join, own invite code) and **Social**
  (friends, requests, conversations). Do not put friends/room invites back in `GlobalPanel`; it is a duel log only.
- `SocialStore` (`public/js/social.js`) owns all social state and calls `app.api.*`.
  `SocialView` (`public/js/chat.js`, `window.SocialView`) only renders that state and dispatches actions.
  Do not keep a second friends/messages copy in another module.
- Every page `show()` must render skeleton/loading, load data through `app.api`, handle errors with a toast,
  and never leave the loading overlay up (`UI.showLoading` is delayed 250ms and `hideLoading` runs in `finally`).
- Page-level modals (`#main-content .modal-overlay`) are hoisted to `<body>` by `ui.liftModalsToBody()`.

## 6. i18n

- Use `t('key')` or the global `t()` for every visible string; add keys to `lang-en.js`, `lang-fa.js`, `lang-ar.js`.
- `t()` falls back to English, so a missing fa/ar key shows English instead of a raw key.
- Dates/numbers: use `toLocaleDateString` with the active language.
- RTL comes from `document.documentElement.dir`; CSS must use logical properties.

## 7. Performance

- Images: `loading="lazy" decoding="async"`; card art comes from the local `/card-images/cards_cropped/` folder.
- Card search is debounced (300ms) and paginated; do not render thousands of nodes at once.
- Social conversations render the newest 50 messages; older pages load on scroll.
- Avoid layout thrash: batch DOM writes, read geometry after writes.
- `window.DM_LITE` and `prefers-reduced-motion` disable animation-heavy CSS effects (foil shine, pings, auras).

## 8. Definition of done for a frontend change

- [ ] No `console.error` / uncaught rejection on page load.
- [ ] Works with the socket offline (HTTP fallback).
- [ ] Works at 320, 390, 820, 1440, 1920 and 3840px widths.
- [ ] Works in English, Persian and Arabic (RTL).
- [ ] Keyboard: Tab order, Enter/Space on custom buttons, Escape closes dialogs and leaves a mobile chat.
- [ ] No `THREE`, `ThreeManager`, `DuelFX`, `#chat-fab` or `.svg()` references remain.

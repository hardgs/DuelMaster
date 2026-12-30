# Yu-Gi-Oh! Web Application - Implementation Plan

## Goal
Build a production-ready Yu-Gi-Oh! web application with: user authentication, deck building/management, card shop (buy/gift), AI duels, friend duel invites via links, duel history, account titles/achievements, lobby with coins, responsive UI/UX for mobile/desktop/tablet, Protobuf + WebSocket for real-time play, card database from JSON (14,709 cards), visual effects, and end-to-end testing.

---

## Architecture

### Tech Stack
- **Backend**: Node.js (Express.js) + `ws` WebSocket library + `protobufjs`
- **Database**: SQLite (better-sqlite3 for performance)
- **Frontend**: Vanilla HTML5/CSS3/ES6+ (no frameworks, minimal deps)
- **Real-time**: WebSocket + Protobuf serialization
- **Auth**: JWT tokens (jsonwebtoken)
- **Testing**: Playwright for E2E tests

### Project Structure
```
yugioh-webapp/
├── package.json
├── proto/
│   └── game.proto
├── src/
│   ├── server.js                    # Entry point
│   ├── config.js                    # Configuration
│   ├── database/
│   │   ├── init.js                  # Schema initialization
│   │   ├── queries.js               # Prepared statements
│   │   └── migrations.js            # Schema migrations
│   ├── auth/
│   │   ├── register.js
│   │   ├── login.js
│   │   ├── jwt.js                   # Token management
│   │   └── middleware.js            # Auth middleware
│   ├── game/
│   │   ├── duel.js                  # Duel engine core
│   │   ├── ai.js                    # AI opponent logic
│   │   ├── cards.js                 # Card logic/effects
│   │   ├── phases.js                # Turn phases
│   │   ├── zones.js                 # Field zones management
│   │   └── state.js                 # Game state machine
│   ├── websocket/
│   │   ├── handler.js               # WS message handler
│   │   ├── protobuf.js              # Protobuf encode/decode
│   │   ├── rooms.js                 # Duel room management
│   │   └── lobby.js                 # Lobby state
│   └── routes/
│       ├── api.js                   # REST API routes
│       └── static.js                # Static file serving
├── public/
│   ├── index.html                   # SPA entry
│   ├── css/
│   │   ├── variables.css            # Design tokens
│   │   ├── reset.css                # CSS reset
│   │   ├── layout.css               # Grid/flex layouts
│   │   ├── components.css           # Reusable components
│   │   ├── duel.css                 # Duel-specific styles
│   │   ├── animations.css           # Visual effects
│   │   └── responsive.css           # Mobile/tablet/desktop
│   ├── js/
│   │   ├── app.js                   # Main app initialization
│   │   ├── router.js                # Client-side routing
│   │   ├── state.js                 # Global state management
│   │   ├── api.js                   # API client
│   │   ├── auth.js                  # Auth UI logic
│   │   ├── deck.js                  # Deck builder
│   │   ├── shop.js                  # Card shop
│   │   ├── duel.js                  # Duel UI
│   │   ├── lobby.js                 # Lobby UI
│   │   ├── history.js               # Duel history
│   │   ├── profile.js               # Profile/titles
│   │   ├── websocket.js             # WS connection manager
│   │   ├── protobuf.js              # Protobuf client
│   │   ├── cards.js                 # Card rendering/data
│   │   └── utils.js                 # Helpers
│   └── assets/
│       └── cards/                   # Card images (lazy loaded)
├── data/
│   └── cardsinfo.json               # Card database (14,709 cards)
├── tests/
│   ├── e2e/
│   │   ├── auth.spec.js
│   │   ├── deck.spec.js
│   │   ├── shop.spec.js
│   │   ├── duel.spec.js
│   │   └── lobby.spec.js
│   └── playwright.config.js
└── scripts/
    ├── import-cards.js              # Import cards to SQLite
    └── generate-protobuf.js         # Generate JS from .proto
```

---

## Compatibility Boundary
- **New surfaces**: REST API, WebSocket protocol, database schema
- **Owner**: Single owner (this project)
- **No external contracts** to maintain
- **Retirement**: N/A (greenfield)

---

## TDD Route
**Mode: auto** → **Decision: light** for most tasks (tiny, low-risk, single-owner)
**Exception: strict** for:
- Authentication (security boundary)
- Duel engine (core game logic, shared state)
- WebSocket protocol (producer/consumer contract)
- Database migrations (persistence)

**Reason**: Most work is UI/feature implementation with obvious focused checks. Core game logic and auth need strict verification.

---

## Change Necessity
**Code required**: Greenfield project - no existing implementation. All features need new code.
**Minimum boundary**: Full stack implementation from database to UI.

---

## Tasks

### Phase 1: Foundation (Tasks 1-5)
| # | Task | Files | Purpose | Verification |
|---|------|-------|---------|--------------|
| 1 | **Project setup & package.json** | `package.json` | Define deps: express, ws, better-sqlite3, protobufjs, jsonwebtoken, bcryptjs, playwright | `npm install` succeeds |
| 2 | **Protobuf schema** | `proto/game.proto`, `scripts/generate-protobuf.js` | Define all WS message types (auth, duel, shop, lobby, deck) | `npm run gen:proto` generates JS |
| 3 | **Database schema & init** | `src/database/init.js`, `src/database/queries.js`, `src/database/migrations.js` | Tables: users, cards, user_cards, decks, deck_cards, duels, duel_logs, titles, user_titles, shop_items, friend_invites | SQLite DB created, queries work |
| 4 | **Import card database** | `scripts/import-cards.js` | Load 14,709 cards from JSON into SQLite with search indexes | All cards imported, search works |
| 5 | **Express server + static serving** | `src/server.js`, `src/config.js`, `src/routes/static.js` | HTTP server, static file serving, CORS, error handling | Server starts, serves `public/` |

### Phase 2: Authentication (Tasks 6-8) - **TDD: strict**
| # | Task | Files | Purpose | Verification |
|---|------|-------|---------|--------------|
| 6 | **JWT utilities** | `src/auth/jwt.js` | Sign/verify tokens, refresh logic | Unit tests pass |
| 7 | **Register/Login API** | `src/auth/register.js`, `src/auth/login.js`, `src/routes/api.js` | POST `/api/auth/register`, `/api/auth/login`, `/api/auth/me` | E2E: register→login→me works |
| 8 | **Auth middleware & frontend** | `src/auth/middleware.js`, `public/js/auth.js`, `public/css/components.css` | Protect routes, login/register UI, token storage | Protected routes redirect, UI works |

### Phase 3: Core Game Engine (Tasks 9-14) - **TDD: strict for duel engine**
| # | Task | Files | Purpose | Verification |
|---|------|-------|---------|--------------|
| 9 | **Card logic & data** | `src/game/cards.js` | Card parsing, effects, validation from DB | Card queries work |
| 10 | **Zone management** | `src/game/zones.js` | Field zones: monster (5), spell/trap (5), graveyard, banished, deck, hand, extra deck | Zone ops tested |
| 11 | **Phase system** | `src/game/phases.js` | Turn phases: Draw, Standby, Main1, Battle, Main2, End | Phase transitions work |
| 12 | **Game state machine** | `src/game/state.js` | State: waiting, mulligan, playing, ended; actions validation | State transitions valid |
| 13 | **Duel engine core** | `src/game/duel.js` | Two-player duel logic, turn management, win conditions | Unit tests for rules |
| 14 | **AI opponent** | `src/game/ai.js` | Basic AI: summon, set, attack, chain priority | AI plays legal moves |

### Phase 4: WebSocket & Protobuf (Tasks 15-18) - **TDD: strict**
| # | Task | Files | Purpose | Verification |
|---|------|-------|---------|--------------|
| 15 | **Protobuf encode/decode** | `src/websocket/protobuf.js` | Wrapper for protobufjs runtime | Encode/decode roundtrip |
| 16 | **WebSocket handler** | `src/websocket/handler.js` | Route messages by type, auth on connect | Message routing works |
| 17 | **Duel rooms** | `src/websocket/rooms.js` | Create/join/leave rooms, spectate, state sync | Room lifecycle tested |
| 18 | **Lobby WebSocket** | `src/websocket/lobby.js` | Lobby state: online users, coin balances, matchmaking | Lobby updates broadcast |

### Phase 5: REST API (Tasks 19-24)
| # | Task | Files | Purpose | Verification |
|---|------|-------|---------|--------------|
| 19 | **Deck API** | `src/routes/api.js` (deck section) | CRUD decks, add/remove cards, validate (40/60 cards) | E2E: create deck, validate |
| 20 | **Shop API** | `src/routes/api.js` (shop section) | List items, buy cards (coins), gift cards to users | E2E: buy/gift works |
| 21 | **Profile/Titles API** | `src/routes/api.js` (profile section) | Get profile, titles, coins, equip title | E2E: profile loads |
| 22 | **Duel History API** | `src/routes/api.js` (history section) | List duels, get replay, filter by date/opponent | E2E: history loads |
| 23 | **Friend Invite API** | `src/routes/api.js` (invite section) | Create invite link, accept invite, start duel | E2E: invite→duel works |
| 24 | **Cards/Search API** | `src/routes/api.js` (cards section) | Search cards by name/type/attribute/level | Search returns results |

### Phase 6: Frontend - Core UI (Tasks 25-30)
| # | Task | Files | Purpose | Verification |
|---|------|-------|---------|--------------|
| 25 | **Design system & variables** | `public/css/variables.css` | Colors, spacing, typography, breakpoints, z-index | Consistent tokens |
| 26 | **Layout & routing** | `public/index.html`, `public/js/router.js`, `public/js/app.js` | SPA shell, hash-based routing, layout regions | Routes navigate |
| 27 | **Auth pages** | `public/js/auth.js`, CSS | Login/register forms, validation, JWT storage | Auth flow works |
| 28 | **Lobby page** | `public/js/lobby.js`, CSS | Online users, coins, quick match, create room | Lobby functional |
| 29 | **Deck builder** | `public/js/deck.js`, CSS | Card grid, filters, drag-drop to deck, validation (40-60) | Deck saves, validates |
| 30 | **Card shop** | `public/js/shop.js`, CSS | Card packs, individual cards, gifting UI, coin balance | Buy/gift works |

### Phase 7: Frontend - Duel UI (Tasks 31-35)
| # | Task | Files | Purpose | Verification |
|---|------|-------|---------|--------------|
| 31 | **Duel field rendering** | `public/js/duel.js`, `public/css/duel.css` | Field zones, hand, graveyard, banished, life points | Field renders correctly |
| 32 | **Card interactions** | `public/js/duel.js` | Hover preview, click to summon/set/activate, drag-drop | Interactions smooth |
| 33 | **Turn & phase UI** | `public/js/duel.js`, CSS | Phase indicator, turn timer, action buttons | Phase shows correctly |
| 34 | **Game log & chat** | `public/js/duel.js`, CSS | Action log, chat messages, system notifications | Log updates real-time |
| 35 | **Visual effects** | `public/css/animations.css`, `public/js/duel.js` | Summon animation, attack animation, damage numbers, glow effects | Effects play smoothly |

### Phase 8: Frontend - Profile & History (Tasks 36-38)
| # | Task | Files | Purpose | Verification |
|---|------|-------|---------|--------------|
| 36 | **Profile page** | `public/js/profile.js`, CSS | Avatar, username, titles, coins, win/loss stats, equip title | Profile displays |
| 37 | **Duel history page** | `public/js/history.js`, CSS | List duels, replay viewer, filters, pagination | History loads |
| 38 | **Responsive polish** | `public/css/responsive.css` | Mobile (<640px), tablet (640-1024px), desktop (>1024px) | All pages responsive |

### Phase 9: Integration & E2E Testing (Tasks 39-42)
| # | Task | Files | Purpose | Verification |
|---|------|-------|---------|--------------|
| 39 | **Playwright config** | `tests/playwright.config.js` | Multi-browser, mobile viewports, trace on failure | Config valid |
| 40 | **Auth E2E tests** | `tests/e2e/auth.spec.js` | Register, login, logout, protected routes | All pass |
| 41 | **Feature E2E tests** | `tests/e2e/*.spec.js` | Deck, shop, duel, lobby, history, invite | All pass |
| 42 | **Production build & deploy prep** | `package.json` scripts, `.env.example` | Build scripts, env config, health check | `npm run build` works |

---

## Verification Strategy

### Unit Tests (Jest) - Strict TDD areas
- Auth: JWT sign/verify, password hash
- Game: Phase transitions, zone ops, win conditions, AI moves
- Protobuf: Encode/decode all message types

### E2E Tests (Playwright) - All user flows
- **Devices**: Desktop (1920x1080), Tablet (768x1024), Mobile (375x667)
- **Browsers**: Chromium, Firefox, WebKit
- **Critical paths**: Auth → Lobby → Deck → Duel (AI) → History → Profile

### Manual Verification Checklist
- [ ] Responsive on all three breakpoints
- [ ] WebSocket reconnection works
- [ ] Card images load (lazy/progressive)
- [ ] Animations 60fps on mobile
- [ ] Duel state syncs correctly
- [ ] Invite link works cross-device

---

## Risks & Mitigations

| Risk | Impact | Mitigation |
|------|--------|------------|
| Yu-Gi-Oh rules complexity | High | Start with simplified rules (Speed Duel format), expand incrementally |
| WebSocket state sync | High | Authoritative server, client prediction + reconciliation |
| 14,709 card images | Medium | Lazy load, use YGOPRODeck CDN, cache aggressively |
| Mobile duel UI | High | Touch-first design, large hit zones, simplified interactions |
| Protobuf schema evolution | Low | Reserve field numbers, use optional fields |

---

## Retirement
N/A - Greenfield project.

---

## Aegis Visibility
This plan creates a durable implementation roadmap for a full-stack real-time multiplayer game with complex game logic, requiring strict TDD on core engine/auth/WS protocol and light TDD on UI features. The plan maps every user-facing feature to executable tasks with verification criteria.
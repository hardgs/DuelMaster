# DuelMaster — v35 (14,478 cards, text-compiled logic for every card family, Extra Deck / Pendulum summons)

## v35
- **Card pool: 500 → 14,478 cards.** `scripts/expand-pool-all.js` adds every real card of `cardsinfo.json` (Skills, Tokens and the "???" placeholder excluded; the previous 500 stay first). `scripts/extract-pool.js` now writes a slimmed `card-data.json` (no set/price lists, first artwork only): 12 MB instead of 21 MB, the SQLite file is 14 MB and imports in under a second.
- **Database**: new `cards.is_tuner` column (migration for existing database files), the official TCG banlist is imported from `banlist_info` (`syncBanlist`: 155 Forbidden / 91 Limited / 7 Semi-Limited) and replaces the hand-typed list whose ids were wrong (89631139 is Blue-Eyes White Dragon, not Pot of Greed). `syncCardPool` deletes removed cards in chunks of 500.
- **All 14,478 cards are playable**: deck building no longer requires owning copies (the client-side lock and the ownership check when saving a deck are removed). The collection still exists (inventory, shop, ownership badges, *owned only* filter) but is informational. Deck validation keeps the standard rules (40–60 main / 0–15 extra / 0–15 side, max 3 copies) and the official TCG banlist.
- **Text-compiled card logic** (new layer, `scripts/effect-compiler/*.mjs` + `src/game/scripting/ir*.js`):
  - the printed text is split into clauses; a clause grammar recognises triggers ("If this card is Normal Summoned:"), timing headers ("Once per turn, during the Main Phase (Quick Effect):"), conditions ("If your LP is 1000 or less", "While this card is equipped"), costs (Tribute / discard / banish / detach / pay LP …), targets ("Target 1 face-up monster your opponent controls;") and ~90 resolution actions (destroy / banish / return / draw / search / Special Summon / stat changes / negate / position changes / locks / look at the top cards …), plus once-per-turn markers and continuous statements;
  - the result is a compact JSON IR (`src/game/scripts/effects.json`, 4 MB) that the runtime turns into the same effect templates the Lua scripts use (activate / ignition / quick / trigger / continuous) — `npm run effects:compile`, `npm run effects:report`;
  - coverage: **9,680 of 13,753 cards with text (70.4 %) have at least one compiled effect**, 20 % have every sentence compiled; 0 compile failures over 11,000 effects. The old generator (`scripts/generate-effect-scripts.js`) crashed on the wider card set and is superseded;
  - hand-written Lua always wins: the registry registers IR cards only for ids without a `lua/cards/<id>.lua` script.
- **Engine rules added for the new effects**: Synchro Summon requires exactly one Tuner (the AI looks for real Tuners now); `direct_attack`, `attack_twice`, `attack_in_defense`, `cannot_be_attack_target`, `no_battle_damage`, `cannot_activate` (and global `lock_spell/trap/monster/all` props) and summon locks are enforced by the rules code; `placeInPendulumZone` and the new `PENDULUM_SET` action (proto regenerated); shared once-per-turn groups ("You can only use 1 of these effects per turn", `limit.group`); serialized cards carry `isPendulum` / `isTuner`.
- **Duel UI**: the Extra Deck pile offers *Xyz / Synchro / Link Summon* buttons when the materials are on the field (tap the materials, the action is sent as soon as the set is legal); Pendulum Monsters get *Place in Pendulum Zone* in the hand menu and *Pendulum Summon* on a Scale; 12 new strings in en/fa/ar.
- **Translations**: `scripts/translate-cards-all.mjs` translates the pool to Persian + Arabic with the z-ai LLM. Resumable (every accepted batch is saved atomically to `scripts/card-translations.json`), quota-aware (the API allows 300 requests per day and 30 per 10 minutes — it stops when the day is used up and continues on the next run), batches sized to the output window (`max_tokens: 16000` is honoured, ~50 cards per request instead of ~20), and a quality gate before an entry is accepted: complete text, every number kept (it caught a hallucinated "1000 ATK" for Insect Queen's 200), Persian/Arabic letters present, echoed English name must match the card; Persian/Arabic digits are normalised. A card that fails the gate 6 times is parked (`--force <ids>` retries it) so it can never burn the daily quota. `scripts/translate-probe.mjs <ids>` sends one request and keeps the raw answer for debugging. The client loads one language file on demand (`cards-i18n-fa.js` / `cards-i18n-ar.js`, `i18n.loadCardLang()`), `cards-i18n-full.js` is gone.
- **Card search in Persian / Arabic**: `scripts/gen-cards-i18n.mjs` also writes `src/game/card-names-i18n.json`; the server indexes it into the new `card_names` table (synced on start only when it changed) and `GET /cards/search?lang=fa|ar` searches the translated names with the same type / attribute / level / ATK filters and pagination as the English search. Spelling variants are folded (Arabic vs. Persian yeh, alef variants, kaf, taa marbuta, zero-width non-joiner, diacritics) by `src/database/name-normalize.js`, the same as `I18n.normalizeName` in the browser for the *owned cards* search. Persian/Arabic input in English mode searches both translated languages.
- `scripted-cards.js` (the "Scripted" badge ids) is generated by the build from both layers; `script:coverage` counts both layers.
- Tests: `tests/search.test.mjs` (7: translated-name search, spelling variants, filters/pagination, idempotent sync; `npm run test:search`). `tests/ir-effects.test.mjs` (7 scenarios: Lua vs IR registry, mass destruction, GY trigger with race/level filter, conditional hand effect, Set-turn rule of a text-compiled Trap, Tuner rule, direct attack). 9 + 27 + 7 + 7 pass; smoke (REST/WS/AI/PvP) passes. `tests/prompt-flow.test.mjs` hangs before any of these changes (pre-existing).
- Cache-bust `?v=v35`.

# DuelMaster — v12 (Lua is the source of truth: all 445 card scripts are real .lua)

## v12
- **Every card script is now a real Lua file.** The 385 scripts that v11 generated directly as JS modules skipped the Lua layer — Lua is the source of truth for card logic (`registry.js`: Lua source -> `tools/luajs` compile -> dist). They were ported back into `lua/cards/` by a new AST transpiler (`scripts/js2lua.mjs`), so the project now has **445 hand-writeable Lua sources** and `src/game/scripts/gen/` is gone:
  - `node scripts/build-cards.js` reports `445 hand-written Lua + 0 generated`;
  - `npm run script:coverage`: 445/445; effect descriptions still land in `public/card-scripts.json` via the Lua `c:kind{ description = ... }` calls;
  - **semantic verification** (`scripts/fingerprint-check.mjs`): for all 385 ported cards the multiset of method calls / string literals / numbers in the Lua-compiled output equals the previously shipped JS (the only diffs are documented constant folds, e.g. `Math.floor(6 / 3)` -> `2`);
  - `npm run test:lua` 39/39, soak: 200 games / 47 554 actions / 170 distinct card effects ran, zero errors.
- **luajs compiler extensions** (all proven byte-identical on the 60 pre-existing Lua scripts):
  - `\u{XXXX}` string escapes decode correctly (`strValue` re-decodes from raw source; luaparse's pseudo-latin1 mode mojibake'd them), so descriptions keep real glyphs like `●` / `☆` / `α`;
  - `aconcat(...)` builtin ports JS spread literals `[...a, ...b]`;
  - `truthy(x)` builtin = full JS truthiness — ported conditions that rely on `0` / `""` being falsy (`if ts.length`, `flag(...) || 1`, `??` chains) behave exactly like the JS originals instead of diverging on Lua truthiness;
  - immediately-invoked function literals compile with proper parens (`(function() ... end)()`).
- Run: `node scripts/js2lua.mjs --write` regenerates Lua sources from a gen snapshot; `node scripts/fingerprint-check.mjs` re-verifies equivalence.
- Cache-bust `?v=v12`.

# DuelMaster — v11 (every card scripted, deck builder rebuilt)

## v11
- **Every effect card has a real script now.** Pool coverage is **445/445** (`npm run script:coverage` — the other 55 pool cards are vanilla and need no script). `scripts/generate-effect-scripts.js` grew to a full effect generator: it emits per-card scripts into `src/game/scripts/gen/` + compiled `dist/cards/`, and the registry is served to the client as `public/card-scripts.json`. Scripting engine fixes in `host.js` / `ops.js` keep the new effect shapes (async select-card prompts, chains) working; `tests/` cover prompts, chains and stale answers (39/39 pass).
- **Deck builder rebuilt.** `public/js/deck.js` was reworked end to end (~1 100 lines changed):
  - two-pane layout — **deck list sidebar** (active deck highlighted, per-deck description) + **deck editor** with name, stats and actions;
  - **Main / Extra / Side section tabs** and a **deck analysis panel** (deck composition analytics, also embedded in the deck details view);
  - card **tiles with drag & drop**, count badges and `+` to add from the inventory / search panel — the card art is visible everywhere, no text-only rows;
  - **mobile**: dedicated editor view tabs (deck list ⇄ editor), the sidebar collapses into a slide-over and `mobile-add` mode hides it so the grid gets the whole screen; tap targets and stat chips reflow for phones.
- Shop + duel pages get the matching `pages.css` / `duel.css` polish; new `deck.*` language keys in en / fa / ar.
- Cache-bust `?v=v11`.

# DuelMaster — v10 (duel ground: every pixel used, bigger hand cards)

## v10
- **No dead space on the duel ground.** The v9 side layout kept the deck / graveyard / extra piles inside the field rows and left the two side gutters ~75 % empty (on a 1920×1080 fullscreen the gutters were ~380 px wide with three small widgets floating in them). The widgets and piles now OWN the whole frame:
  - **side layout** (desktop, tablets / phones in landscape): a **top strip** with the turn label + the four phase buttons on the left and the opponent's hand peeking at the centre; **two full-height side gutters** — left: opponent bar + opponent deck / graveyard / extra piles, right: my extra / graveyard / deck piles + my bar — and a **bottom strip** with the status (hint / deciding / chain / last 3 actions) on the left, **MY HAND in the middle** and the phase buttons (Next / End turn / log / settings / surrender) on the right. Master-Duel-style command layout, nothing floats, nothing overlaps.
  - **The piles moved into the gutters** on wide screens (real game zones in the old empty margins, full card-size thumbs with count badges, still clickable to browse). The field rows become symmetric: five zones centred under each other.
  - **stack layout** (phones / tablets in portrait) unchanged in structure: opp hand · opp bar strip · opp field · phases/buttons · status · my bar strip · my field · my hand. The gutters collapse into the two bar strips there and the piles that flank the field rows serve as before.
- **Bigger hand cards.** Hand cards now have their own size variable `--hw` = 1.25 × field card width on wide screens (1.12 on small ones) and the hand row shows 58 % of the card. On a 1920×1080 fullscreen: field cards 144 px (was 151 — the strips cost ~5 %), **hand cards 180 px (was 151, +20 %)** and the hand spans the centre column so 5–7 cards show without overlap. Hovering / selecting a card still lifts it fully out of the hand.
- **fitBoard() v10**: computes the two strip heights, the gutter minimum (236 px), the hand size and both candidate layouts; still "one fixed card size per screen" (sizes depend only on the viewport, never on the game state). The gap between the two fields is capped (10–64 px) so width-bound screens can't grow a huge empty band; on short side screens (phones held sideways) the action buttons collapse into one compact row and the piles slim down so everything fits at 47 px cards.
- **4K / big monitors**: the 240 px card cap was removed (now 360 px) — a 3840×2160 fullscreen now renders ~300 px cards instead of stopping at 240.
- **Hover preview scales** with the cards (was a fixed 230 px, now up to 320 px on big screens).
- **RTL unchanged**: the arena stays physical LTR; only text overlays flip (verified in fa at 768×1024).
- Cache-bust `?v=v10`.

# DuelMaster — v9 (duel ground: stable layout, no overlapping widgets, auto-fullscreen)

## v9
- **Floating widgets no longer overlap.** Player bars, phase strip, buttons, hint / "opponent is deciding" / chain / action feed used to be absolutely positioned over the board (and the menu button sat on top of the opponent bar). Now every widget owns a slot of one CSS grid (`.dl-board`), nothing floats over cards:
  - **side layout** (desktop, tablets/phones in landscape): opponent bar + phases + status on the left, buttons + my bar on the right (menu button keeps the top-right corner free), board in the middle at full screen height.
  - **stack layout** (phones/tablets in portrait): opp hand · opp bar · opp field · phases · buttons · status · my field · my bar · my hand.
  - `fitBoard()` tries both and keeps the one with bigger cards. Phone buttons keep their text labels again (they were icon-only), phase chips are readable (Main 1 / Main 2 were identical icons).
  - The four transient messages (hint, opponent deciding, chain, last action) share ONE fixed-size status slot with priority hint > deciding > chain > feed.
- **Card slots keep a fixed size.** Root cause: empty rows collapsed to 20 % and face-down rows "tucked" to 78 %, so every summon/set changed the row budget and re-sized ALL cards. Rows are now always full height and `--cw` depends only on the screen (verified: identical `--cw` and slot size on an empty and a full board, 8 screen sizes).
- Hands peek out of the screen edges (opponent top, mine bottom) instead of covering the spell/trap row; hand overlap adapts to the card count (12-card hand verified on 360 px).
- **Fullscreen**: the duel opens fullscreen by itself (right away if the duel starts from a click; otherwise on the first tap/key in the duel — browsers require a gesture). The on-board fullscreen button and the fake-fullscreen mode are gone; the menu button keeps one Fullscreen/Exit entry. If the player leaves fullscreen (Esc) it is not forced again. iPhone Safari has no Fullscreen API: header/bottom bars are already hidden in duels, and "Add to Home Screen" gives true fullscreen.
- Menu button + its sheet stay on the physical right (also fa/ar); in-duel toasts moved to a top-centre strip clear of that corner. "Rotate your phone" hint removed (landscape is no longer bigger than portrait on phones).
- Cache-bust `?v=v9`.

# DuelMaster — v8 (UI/UX, responsive, translation, notification fixes)

## v8
- **Notifications**: the toast X had NO click handler (only the body click was bound) — it now removes the toast (with sound + height-collapse). Bell: added per-item × and wired the header button as "Clear all" (it was unbound). New keys `bell.remove`, `ui.dismiss` in en/fa/ar.
- **Toasts in duels** go to the top (they covered the hand on phones); message line hidden on phones to save space.
- **Translation**: server errors/messages (always English) are now translated client-side for fa/ar (`js/lang-server.js`, ~75 exact + 13 pattern rules, applied centrally in `showToast`). Hardcoded English in shop/deck buttons + tooltips replaced by `ui.*` keys. Arabic/Persian letter-spacing/uppercase removed on headings, phases, chain title.
- **Duel ground in RTL**: the arena no longer mirrors in fa/ar (zones, piles, hand, phases keep their physical layout); only text overlays flip to RTL. Physical `margin-left/right`/`text-align:left` replaced with logical properties.
- **Duel responsiveness**: hand overlap now adapts to card count (never overflows); `fitBoard` supports short landscape (phones sideways) — cards sized by height, player bars/phases/buttons move into the side gutters; min card size no longer forces overflow; tablet portrait uses narrower piles; phase strip compact on phones (only the active phase shows its label); `orientationchange` + `visualViewport` resize handled; one-time "rotate your phone" hint on portrait phones.
- **Header/nav**: duplicate header nav + hamburger hidden below 1024px (bottom bar already does it); smaller header controls on phones; notification/language/user dropdowns anchor to the screen on phones (no longer slide off-screen); RTL-aware user dropdown; landscape-phone bottom bar; modals clamp to dvh.
- Stale TV rule `.dl{grid-template-columns:24rem …}` (side panel removed in v6) deleted. Cache-bust `?v=v8` on every CSS/JS.
- Not verifiable in this build environment (no node_modules / browser): please run `npm i && npm start` and check the duel at 390x844, 844x390, 768x1024 and 1440x900 in en + fa.

# DuelMaster — merged build (v7)

## v6/v7 — THE MERGE: animations + sounds + VFX (from "DuelMaster-fixed") into the v5 UI/UX, minimized arena, 2x cards

This build merges the two uploaded versions:
- **DuelMaster-fixed (round 4)** contributed the duel animation / audio / VFX layer: queued server updates with card flights (FLIP), attack lunges with beams + impacts, destruction explosions, banish vortex, activation cut-ins, three.js particles/shockwaves/rings, drifting star background tinted by whose turn it is, screen shake, LP float numbers, action feed, turn banners, low-LP heartbeat vignette, attack arrow, 42 synthesized sounds (10 duel-extras sounds were missing from v5 and are restored).
- **DuelMaster v5** contributed everything else: Millennium Arcane design, responsiveness ladder, i18n (en/fa/ar), focus mode, fullscreen, resume-duel, prompts/chain UI, 500-card pool, deck builder, shop, learn page, cPanel deploy.

### Merged duel screen (public/js/duel.js rewritten as one file)
- Server pushes now carry `DuelEvent` lists (`proto/game.proto`, descriptor regenerated). The engine (`src/game/duel.js`, `scripting/ops.js`, `host.js`, `api.js`) emits summon/set/flip/position/move/draw/lp/attack/attack_negated/activate/negate/phase/turn events; the websocket handler masks hidden events per viewer. Type-999 resync probes are answered silently (no more "Unknown action type" toast after a mid-duel reload).
- The client queues updates and plays them one after another (chain of 5 effects is watchable). Preferences persist in localStorage: 3D effects (High/Low/Off), animation speed (Normal/Fast/Instant), SFX on/off, move highlights; settings gear lives in the duel action strip.
- Drag & drop from the hand onto a free zone (opens the zone-aware menu), hover zoom preview, click = action menu with **Card info** first, right-click / long-press = card info anywhere.

### Info button REMOVED — click any card for information
- The side info panel and the info button are gone (they stole width and were invisible/useless on desktop). Clicking ANY card (yours, the opponent's, prompt grids) opens a large card-information modal: art, localized name/type/attribute/species/rarity tags, ATK/DEF, full effect text and the scripted-effects list. Own cards on your turn get the action menu with "Card info" as the first entry; opponent/other cards open the info modal directly.

### Duel log minimized into ONE global panel
- The arena keeps only a small fading feed (last 4 actions). The full live duel log moved into the new **global panel** (scroll button in the header on every page + scroll button in the duel action strip): one drawer with three tabs — **Duel Log** (live, localized), **Rooms** (open rooms, join directly), **Friends** (create/copy invite codes, join a friend's code, your active invites).

### Cards are BIG — "minimize everything" tricks (measured)
- No side panel, no info tab, no pile labels (icon + count only), piles narrowed to 0.62x card width on desktop / 0.24x on phones, floating player bars and a floating phase/action strip (zero layout height), hand reserves 0.54 card heights, opponent hand peeks at 0.14.
- **Dynamic rows**: empty rows collapse to a slim 20% slot; rows whose cards are all face-down "tuck" to 78% (name strip stays visible). The freed height goes straight into card width.
- Result (`--cw` measured in a real duel): 1440x900 desktop **192px** (was ~97 in v5), 1280x768 laptop **170px** (was 76), phone 390px **61px** (was 55; width-bound — 7 columns must fit). Max cap raised to 240 x root font scale, so 1440p/4K/TV screens keep growing.
- `grid-auto-rows: 100%` keeps collapsed rows from being re-inflated by pile cards.

### Fixes found during merge testing
- `[hidden]` display rule scoped to the arena (a global rule black-screened the whole app on boot).
- Phone LP text/bar compacted; RTL mirrored drawer for the global panel.
- Full test suite passes: 39 lua/cards/prompt tests, 200-game soak, smoke E2E (REST + WS + AI + PvP + rooms), protobuf round-trip for the new events.

## v5 — launch-error fixes, bigger PC cards, fullscreen duel

### Console errors from the launch report — fixed
- **"Route error: Protobuf not loaded. Call loadProtobuf() first."** — the lobby used to call `sendJoinLobby()` while the protobuf descriptor fetch was still in flight, so the first visit to `#lobby` threw and showed "Failed to load page". `app.init()` now awaits `Protobuf.loadProtobuf()` before the first route renders, `Lobby.show()` awaits it too, and `sendJoinLobby()` itself is async-safe (waits for the descriptor, cached after the first load) instead of throwing.
- **"The AudioContext was not allowed to start" (x5)** — hover sounds created the AudioContext before any real user gesture (hover is not a gesture). The sound engine now refuses to create the context until the first click / key / touch, so the warning is gone and the first real click still unlocks audio + music.
- **404 /assets/packs/starter.png · booster.png · mega.png** — the shop seeds referenced three pack images that never existed. Generated real pack art (`scripts/make-packart.py` → 600×840 PNGs with gold foil frame, card-back fan, name banner); shop now renders Starter / Booster / Mega packs with artwork.

### Bigger duel cards on PC & long screens (measured)
- `fitBoard` vertical budget rebuilt: compact player bars (44px) + slimmer mid strip, the hand reserves 0.8 card heights (raised card tops may overlap the deck row slightly) and the opponent hand peeks at 0.34 (was 0.5), so the board spends its height on cards.
- Result (Playwright, real duel): desktop 1080p **118px** (was ~97), laptop 768p **76px** (was ~62), tablet **100px** (was ~83), phones unchanged (width-bound, 55px on a 390px phone). Max card cap raised 118 → 150 × root scale so 2K/4K TVs keep growing.
- **Fullscreen on the duel ground**: new expand button in the duel action bar (hidden automatically when the browser has no Fullscreen API, e.g. iOS Safari). Icon toggles expand/compress, the board re-fits when entering/leaving, and leaving the duel exits fullscreen. Localized (en/fa/ar).

### Small stuff
- Lobby "Create Room" dialog: password label + placeholder were hard-coded English → localized (`lobby.passwordOptional`, reuses `lobby.roomPasswordPh`).
- Phones: the deck-builder card search no longer traps results in a 28rem inner scroll box — the page scrolls as one, so no options hide below a clipped box.
- Cache: all assets bumped to `?v=v5`.

## v4 — duel translation, focus mode, resume, cPanel

### Cards & duel fully translated (Persian + Arabic)
- **All 500 cards** now carry Persian + Arabic names and effect texts (`public/js/cards-i18n-full.js`, generated by `scripts/translate-cards.mjs`; the 60 hand-written special-card translations in `cards-i18n.js` always win). Metadata only — card art is untouched, as requested.
- The duel screen is fully localized: card names on frames/inspect panel/prompt grids/card menus, type/species/attribute tags, effect-kind labels, phases, turn banners, action log (server log sentences are rebuilt in the active language with pattern matching), prompts (Confirm/Pass/Yes/No/Attack-Position/Defense-Position), pile modals, hints, surrender & victory screens, replay log.
- New UI strings + `type.*`/`race.*` keys for all 24 card types and 38 species in en/fa/ar.

### Duel focus mode (one button, clean board)
- During a duel the header, bottom nav and footer are hidden; ONE floating menu button (top corner, RTL-aware) opens a sheet with: Return-to-duel (live dot), Lobby/Deck/Shop/Learn/Profile/History, background-music toggle, language cycle, logout.
- The duel board now uses the full viewport height (no header offset) — cards get bigger automatically.

### Resume a duel after leaving it
- While a duel is running you can browse to Shop/Lobby/Deck (from the duel menu); a gold **“Return to duel”** pill floats above the bottom bar and jumps straight back — the duel state stays alive in memory and keeps receiving live updates.
- The duel id is kept in sessionStorage: after a page reload mid-duel the client re-syncs the full state from the server (harmless invalid action → server pushes a fresh `duelUpdate`), so the duel continues where it was.
- If the duel ends while you are on another page you get a toast instead of the duel-screen modal.

### Bigger cards everywhere
- Deck/search grids: phones 9.2→10.6rem (min 9.4 on tiny phones), tablets 9.8→11rem, TVs 11→12.5rem; deck lists 10.5→12rem. Base card sizes in `cards.js`: small 132→150px, normal 190→215px, large 250→300px.
- Duel board: phones now render ~65px cards (was ~45px) by tightening gaps and narrowing deck/grave piles to 0.78×; min card width raised 32→38px; max raised 96→118 × root scale. Phase chips wrap instead of clipping on phones.

### z-index rebuilt (the phone-layering bug)
- One coherent ladder (`variables.css`): content 1 < header 300 < bottom-nav 400 < duel FAB 600 < modal 700 < dropdowns 800 < tooltip 850 < toasts 950 < loading 1000.
- **Root cause of “bars cover dialogs” fixed**: page modals (quick duel, purchase, avatar, replay…) were rendered inside `.main-content` whose `z-index: 1` created a stacking context — on phones the fixed bottom bar sat above every modal and swallowed its taps. All inline page modals are now hoisted to `<body>` after each route render (`ui.liftModalsToBody()`).
- RTL fixes: side panel slides from the correct side, chain links & log use logical borders.

### Login / register
- The login field is now clearly labelled **“Username or Email”** with a matching placeholder and a helper line (“You can sign in with either your username or your email address”); RTL-safe attributes (`autocapitalize=none`, `spellcheck=false`). Fixed two template-literal bugs that printed raw `${t(...)}` on the register form.

### cPanel / Node.js deployment
- `app.js` Passenger startup file, `.htaccess` (blocks web access to data/src/node_modules/.env when the folder lives in public_html), `postinstall` npm script (installs + builds card scripts in one click via cPanel “Run NPM Install”), esbuild moved to production dependencies.
- **docs/DEPLOY-CPANEL.md** (copy at repo root): step-by-step cPanel “Setup Node.js App” guide — upload, Node 20+, app root/URL/startup file, environment variables (NODE_ENV, JWT_SECRET generator, TRUST_PROXY), npm install + build, WebSocket notes, Plan B for plain Node hosts (pm2/nginx snippet), troubleshooting.


## UI/UX Redesign (v2 — "Millennium Arcane")

### Full redesign
- New design system (variables.css): obsidian-navy surfaces with layered depth, millennium-gold primary, arcane-violet secondary, rgb color tokens, fluid typography (`clamp`), consistent radii/shadows, richer z-index ladder.
- Root font-size ladder: 16px phones → 16.5/17/18 desktops → **20px full-HD TV, 24px 2K TV, 30px 4K TV**. The whole UI is rem-based so every page, control and the duel arena scale for TVs.
- All 8 stylesheets rewritten (reset/layout/components/duel/pages/animations/responsive). Removed ~60% dead selectors that targeted classes no page renders; every real class is now styled.
- Ambient background layer (pure CSS orbs + grid), redesigned loading screen (crown emblem + ring), gold-gradient logo mark, glassmorphism header, refined buttons (gradient/glow/danger/success), form focus glows, modals → bottom sheets on phones, type-colored accents everywhere.
- Page headers (`page-title`) with icon + subtitle for lobby/deck/shop/history and now **Profile** (was missing, broke a Playwright assertion).
- New card back (generated `assets/cards/back.png`) + real default avatar (the old `default.png` was an SVG mislabeled as PNG — every `<img>` that used it rendered broken).

### Responsive (phones / tablets / laptops / desktops / TVs)
- Unified responsive ladder: <400 (small phones), <640 (phone), 640–1023 (tablet), 1024–1535 (laptop), 1536–1919 (desktop), ≥1920 (TV), ≥2560 (2K TV), plus landscape-phone and short-viewport rules, touch-device pass (`hover:none`), high-DPI, high-contrast, print.
- Duel arena: board card size now scales down to 32px on ≤400px phones (7-zone row always fits) and scales UP on TVs with the root font; side panel → slide-in drawer on tablet/phone; compact HUD in landscape; menu becomes bottom sheet.
- Safe-area insets (notched phones) on header, main content, modals, toasts, footer.

### Toasts — rebuilt
- Fixed the animation conflict (`animate-slide-right` was overriding the toast enter/leave keyframes via cascade order).
- Capped at 4 (oldest auto-dismisses), duplicate suppression within 2s, enter animation unified, smooth height-collapse on removal (stack glides up), lifetime progress bar synced with the JS timer, pause-on-hover pauses both, swipe-to-dismiss on touch, top-right on desktop / top-center edge-to-edge on phones, `role=status`/`role=alert`, errors outlive info toasts.

### Gameplay UX bugs found & fixed during redesign
- **Login was impossible**: the login form never rendered a username/email field (register-only block). Login now accepts username or email.
- **Deck editor was broken**: API returns flat card rows but the renderer read a nested `cardItem.card` — every deck row showed a blank name and a card-back thumbnail. Now shows real art + names.
- Deck editor grid: 2 visible panels (sidebar XOR editor, + search) no longer leave an empty third column (`editor-open` class).
- Logout kept the stale user chip + dropdown open in the header. Fixed.
- Card hover-preview tooltip now measures itself and flips/clamps inside the viewport (was hardcoded 340px and went off-screen on phones).

### Cards — pool expanded to 400
- `scripts/expand-pool.js` adds **300 curated cards** (exactly) from cardsinfo.json to the 100 scripted originals: 65 effect, 15 normal, 8 ritual, 18 fusion, 16 synchro, 16 xyz, 18 link, 95 spells, 49 traps — picked by reprint popularity with archetype/race/attribute diversity caps; zero tokens/skills/placeholders. `npm run pool:extract` regenerated card-data.json; shop packs and deck search now draw from 400 cards. All 60 Lua scripts still compile; full E2E suite passes.

## Security
- Path traversal: `/js/../../src/config.js` served server source. Static serving rewritten (express.static).
- `.env` was never applied (dotenv loaded after config) -> public default JWT secret was used. Fixed; prod refuses weak secret.
- Shop: negative quantity gave free coins; "1000 Coins for 100 coins" items; race conditions. Fixed (validation + atomic tx), coin items removed.
- Guest accounts all used password `guest123456`. Now server-side guest with random password.
- Tokens no longer stored in localStorage (httpOnly cookies only). WS handshake authenticates via cookie + Origin check.
- Profile of other users leaked email/coins. Avatar URL validated. CORS `*`+credentials removed. Strict rate limit on auth endpoints. Invite codes use crypto RNG.

## Backend
- Seed data (titles, shop, banlist) never inserted (`db.run(sql, ...args)`); shop was empty. Cards auto-import on first start.
- sql.js: `export()` reset foreign_keys; save was non-atomic; DB_PATH ignored. Fixed (debounced, atomic write).
- Transactions interleaved between requests -> serialized with a mutex.
- Shop buy threw ReferenceError after committing. Rewritten. Real daily reward endpoint.
- Deck save atomic + validated (ownership, extra deck rules); deck counts used row count instead of SUM.
- History filters were ignored; AI wins counted as draws; titles never unlocked; starter deck was alphabetical + could contain Extra Deck cards.
- WebSocket handler: `DuelEngine` was not imported; PvP could not start; decks were empty (no `cards_json`); AI played using the human's cards; no phase rules; LP not tracked; disconnect handling + reconnect grace; per-socket rate limit.

## Protocol / client
- Client had no server->client message types (every server message ignored); stale duplicate protobuf descriptor; `startAIDuel` field name mismatch; snake_case vs camelCase payloads dropped fields; proto duel shapes didn't match engine/client.
- `protobufjs` / `three` served locally (no CDN/esm.sh dependency).
- Client: duplicate `connect()`, blocking WS init, no token refresh on 401, send queue, session restore, deck pagination, deck field names, broken HTML comment, missing icons.

## Design
- ~230 CSS classes used by the UI had no styles (auth, lobby, deck builder, shop, profile, history, replay, loading overlay). Added `public/css/pages.css`.

## Tests
`npm run test:smoke` (backend REST + WS + AI duel + PvP).

## Known gaps
Tribute summons, chains/prompts and many card effects are not implemented in the duel UI/engine. Replay page is untested.

## Round 2
- **WebSocket-only API**: decks, cards, shop, profile, titles, history, invites, leaderboard now run over the socket (`RpcRequest/RpcResponse` in `proto/game.proto`, dispatcher in `src/websocket/rpc.js`). Only login/register/guest/refresh/logout/me stay on HTTP (they must set cookies). `/api/*` otherwise returns 404.
- **Duel UI rewritten** (`public/js/duel.js`, `public/css/duel.css`): labelled Deck / Extra / Graveyard / Banished piles with counts (click to browse), card inspector, duel log, phase bar, action menu per card (summon, set, tribute, flip, position, attack, activate), target selection, LP animations, turn banner, mobile layout.
- Engine: tribute/zone validation, first-turn no-attack, face-down attacks, position-change rules, field spells, Pot of Greed / Raigeki / Dark Hole / Heavy Storm.
- **Assets**: all sounds/music are synthesised with Web Audio (no files needed), missing avatar/pack/shop/title images replaced with generated SVGs, **Font Awesome** served locally from `/vendor/fa` and used instead of inline SVGs.

## Round 3 - card pool + Lua card scripts
- **Card pool = 100 cards** (`src/game/card-pool.json`, data in `src/game/card-data.json`). The DB, starter decks, shop packs and search contain only these; the 21 MB `cardsinfo.json` is only needed to extend the pool (`npm run pool:extract`).
- **Card logic is written in Lua** (`lua/cards/<id>.lua`, 60 scripts = every effect monster/Spell/Trap in the pool; 40 vanilla monsters need none) and **compiled to JS at build time** by `tools/luajs` (luaparse AST -> scope/async analysis -> codegen). The game only loads the generated modules (`src/game/scripts/dist`). Lua semantics are preserved (truthiness, 1-based lists, and/or); async is inferred for prompts; errors report file:line:col.
- Scripting runtime (`src/game/scripting`): effect kinds (activate/ignition/quick/trigger/continuous), event triggers, chain with response windows, costs/targets, once-per-turn limits, continuous stat/rule effects, temporary modifiers, prompts to players (select cards, yes/no, options, chain responses), and the `g:*` game API. Docs: `docs/SCRIPTING.md`.
- Duel UI: prompt dialogs, chain panel, "opponent is deciding" indicator, effect text from the scripts in the inspector, Activate button driven by the engine (`canActivate`).
- Bugs found by the new tests: AI crashed on empty target list, hand limit, battle events, field-spell zone.
- Tools/tests: `npm run build:cards | check:cards | script:new | script:coverage | test:lua | test:soak`. 39 unit/scenario tests + a 400-game random soak (no crashes, no stuck chains).

# v3 — i18n + mobile UX + music + learn trial + 500-card pool with scripts

## Languages (i18n): English / فارسی / العربية
- New `public/js/i18n.js` engine + `lang-en.js`, `lang-fa.js`, `lang-ar.js` dictionaries (~250 keys each). Language switcher (globe) in the header; choice persisted in localStorage; browser-language auto-detect on first visit.
- Full RTL: `dir="rtl"` on <html>, mirrored header/toasts/dropdowns/duel edges, Vazirmatn font for fa/ar, letter-spacing reset for Arabic script. Re-render of the current page happens instantly on switch.
- All pages translated (auth, lobby, deck builder, shop, profile, history, learn, duel HUD labels, toasts, confirm/prompt dialogs).
- **Special cards localized**: all 60+ scripted special cards carry Persian and Arabic names + effect texts (`cards-i18n.js`); card types, attributes, monster species and rarities are translated too. The big card-details view picks the right language automatically.

## Cards are BIG now (the #1 complaint)
- CSS owns card size inside every grid (`width:100% !important` + aspect-ratio), so cards fill their cells instead of shrinking: phone grids min 9.2rem columns (was 4.8rem!), tablets 9.8rem, TV 11rem+; deck editor cards and rows enlarged too.
- Every card now shows its **name** (overlay on the art, always visible on touch), a rarity stripe, and a round "+" quick-add button in the deck search.
- Card rendering in JS bumped: small 132px / normal 190px / large 250px.

## See card information — solved
- Tap/click ANY card anywhere → a large **Card Details** modal: big art, name, localized type/attribute/species/rarity chips, ATK/DEF/Level stats and the full card text in readable typography (localized for fa/ar on special cards). Scripted cards carry a gold "Scripted Effect" badge.
- Deck search: click = details, "+" = add to deck, drag = add to deck.

## Toasts — fixed (no more vanishing on click)
- Clicking a toast body/icon **pins** it (timer pauses, hint shown) instead of removing it; only the explicit × button or swipe dismisses. Errors stay 8s, warnings 6s, info 4.5s by default; close target enlarged to a 36px touch button.
- New **notifications bell** with unread badge: every toast is archived (last 30, localStorage) so nothing disappears forever; opening the bell marks all as read.

## Background music — CaliNova "Catwomen 2"
- The uploaded track ships as `/assets/music/theme.m4a` and loops as global background music (starts on the first user gesture, autoplay-safe), with a header music toggle (persists). SFX stay synthesized; per-page generative ambience is muted while the track plays.

## Learn trial
- New "Learn" page (`#learn`, top + bottom nav): 8 illustrated lessons (LP, phases, summoning, battle, spells/traps, extra deck, scripted cards, strategy) with a progress bar and 3 quiz checks; progress persists.
- **Practice Duel vs AI**: one click starts an easy AI duel with a coaching bar that explains the current phase; exit stops coaching.

## Responsive polish (phone / tablet / laptop / TV)
- New bottom navigation bar for phones/tablets (thumb-friendly, hides top labels), safe-area insets for notched devices, toasts move above the bar on mobile.
- Landscape-phone and short-viewport rules kept; username hidden on ≤399px so music/bell/language fit; touch targets ≥2.5rem.

## Card pool → 500 with effect scripts
- `scripts/expand-pool-500.js` adds 100 curated cards (40 effect, 25 spell, 20 trap, 5 xyz, 4 link, 3 synchro, 2 fusion, 1 ritual) — pool is now exactly 500; `npm run pool:extract` regenerates card-data.json; DB auto-syncs on start.
- `scripts/generate-effect-scripts.js` parses printed effect text into working `defineCard` modules (`src/game/scripts/gen/`): draw, burn, heal, mass/target destroy, banish, bounce, search, special summon, negate (counter traps), attack triggers, flip effects, on-summon triggers, continuous stat boosts and battle immunity. 142 scripts total now load (60 hand-written Lua + 82 generated); `npm run build:cards` merges them into the server bundle, browser bundle and the UI manifest. Cards whose printed text needs bespoke logic keep their printed text (no fake effects).

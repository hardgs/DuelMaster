# Duel Master — v35 (full package)

Yu-Gi-Oh! fan web app with real-time duels (AI + PvP), deck builder, shop — English / فارسی / العربية.

## What's new in v35

- **14,478 cards** — every real card of the card database (Skills, Tokens and "???" placeholders excluded): 9,453 monsters, 2,920 Spells, 2,105 Traps. The old pool had 500.
- **Logic for every card family — all in Lua.** Every card with logic has a Lua script in `lua/cards/<id>.lua` (9,816 scripts: 445 hand-written + 9,371 written from the printed card text). Shared Lua helpers live in `lua/lib/card-kit.lua`. The scripts are compiled to JavaScript by `tools/luajs` (`npm run build:cards`) and the server loads the generated modules from `src/game/scripts/dist` (already built in this repo). Triggers, costs, targets, once-per-turn limits, searches, Special Summons, stat changes, negations, continuous effects and more live in Lua.
  - About **70 % of the cards with text** get at least one working effect (the rest keep their printed text and play as vanilla). `npm run script:coverage` shows which cards still have no script.
- **Extra Deck and Pendulum summons in the duel UI**: open your Extra Deck pile and press *Xyz / Synchro / Link Summon*, then tap the materials. Pendulum Monsters can be placed in the Pendulum Zones from the hand menu and Pendulum Summoned. Synchro Summons now need exactly one Tuner.
- **Official TCG banlist** (Forbidden / Limited / Semi-Limited) is imported from the card data and used by *Validate deck*. The old hand-typed list had wrong ids (it forbade Blue-Eyes White Dragon).
- **Persian + Arabic translations** for the card pool (names and full effect text), produced by the z-ai LLM with a quality gate (complete text, every number kept, card name matched). They load per language on demand (`/js/cards-i18n-fa.js`, `/js/cards-i18n-ar.js`) instead of one huge file on every page; cards without a translation yet fall back to English. The translation pipeline (`npm run translate:cards`) is resumable and stops itself when the API's daily request quota (300 requests ≈ 15,000 cards) is used up — run it again the next day until `npm run translate:check` reports zero.
- **Search in your own language**: the deck builder's card search also matches the Persian / Arabic card names (with the usual filters and pagination), and it tolerates spelling variants (Persian or Arabic yeh, alef forms, zero-width non-joiner…).
- Engine: direct attacks, double attacks, attacking in Defense Position, "cannot be targeted for attacks", "no battle damage", "cannot activate" locks and "cannot summon" locks are supported by card effects.

## Run it
```bash
npm install        # once (no card build needed: the compiled scripts are in the repo)
npm start          # http://localhost:3000
npm run build:cards  # only after you edit Lua scripts (compiles lua/cards -> src/game/scripts/dist)
```
The SQLite database auto-creates and auto-imports the card pool on first start (~1 s). Guest play works without an account.

## Useful commands
```bash
npm run build:cards       # compile Lua scripts + shared kit -> JS modules and the UI effect manifest
npm run check:cards       # compile-check every Lua script, write nothing
npm run script:coverage   # cards with a Lua script vs cards still missing one
npm run cards:audit       # compare every Lua script with its printed card text
npm run cards:generate    # re-parse card texts into Lua (keeps hand-written scripts)
npm run cards:missing     # generate Lua for cards that still have no script
npm run pool:all          # rebuild the pool (all cards) + card-data.json
npm run translate:cards   # translate the pool to fa/ar with the LLM (resumable; stops at the daily API quota), then build the client files
npm run translate:check   # how many cards still need a translation
npm run test:search       # Persian/Arabic card search
npm run test:lua          # compiler + card + generated-Lua scenarios
npm run test:smoke        # backend REST + WS + AI duel + PvP
```

## Put it on cPanel
See **DEPLOY-CPANEL.md** (also in docs/). Short version: cPanel → Setup Node.js App → Node 20+, Application root = the project folder, Startup file = `app.js`, add `NODE_ENV=production` + a `JWT_SECRET`, then Run NPM Install → Start.

## Card logic and translations: how complete is it?
Every card of the pool can be put into a deck right away (no ownership grind); *Validate deck* still enforces deck sizes, the 3-copy rule and the official TCG banlist.
- `scripts/generate-lua-effects.mjs` reads every printed card text and writes real Lua logic for it: trigger/ignition/quick/activation/continuous effects with conditions, costs, targets and resolution steps. It has generated or upgraded scripts for most effect cards (12,196 Lua scripts: 60 hand-written + 10,261 generated/upgraded + 1,875 that kept an older script). The remaining ~1,560 cards use wording the parser does not understand yet (counters, control changes, damage-step timing, Xyz material attachments, …) and still need a script. `npm run script:coverage` lists them, and `npm run cards:audit` compares every script with its card text (operations, protections, targets, costs, limits). Edit or add a script in `lua/cards/<id>.lua`, then run `npm run build:cards`.
- Persian/Arabic translations are produced by an LLM in batches; `npm run translate:check` tells how many cards are done. 2,239 cards are translated in this package (plus the 60 hand-translated special cards); the rest fall back to their English name and text. The translation API allows 300 requests per day (≈ 15,000 cards), so `npm run translate:cards` finishes the pool in about one more run after the quota resets.

Full technical change log: `CHANGES.md`. Card scripting: `docs/SCRIPTING.md`.

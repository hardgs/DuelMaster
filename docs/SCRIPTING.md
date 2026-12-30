# Card scripting

Every card has two parts:

| part | where | what |
|---|---|---|
| **metadata** | `src/game/card-data.json` (imported into the DB) | name, type, ATK/DEF, level, race, attribute, text |
| **logic** | `lua/cards/<id>.lua` | what the card *does* |

Only the cards listed in `src/game/card-pool.json` exist in the game (currently **14,478**, every real card of the database). Normal Monsters need no script; every
effect monster, Spell and Trap needs one. `npm run script:coverage` tells you what is missing.

```
lua/cards/55144522.lua ──build──▶ src/game/scripts/dist/cards/55144522.js ──┐
   (you write Lua)       (tools/luajs)    (generated, readable ES module)    ├─▶ server loads dist/index.js (authoritative duels)
                                                                              └─▶ public/js/cards.bundle.js (minified, no Node APIs)
```
**No Lua runs in the game.** `npm run build:cards` (also run by `npm start`) translates every script to plain JavaScript; the server
only loads the generated modules. The compiler checks scripts at build time (syntax, unknown API names, async rules) and reports
`file:line:col`.

## Workflow

```
npm run script:new -- 83764719     # scaffold lua/cards/<id>.lua with the card text as a comment
npm run build:cards                # compile (npm run check:cards = compile only, no output)
npm run test:lua                   # compiler tests + 27 card scenarios + prompt protocol
npm run script:coverage            # which cards still need a script
```
Adding a card to the pool: add `{id, name, kind}` to `src/game/card-pool.json`, run `npm run pool:extract` (copies its record out of
`cardsinfo.json`), write its script, build.

## Three sources of card logic (v35)

| layer | cards | source | built by |
|---|---|---|---|
| hand-written Lua | 445 | `lua/cards/<id>.lua` | `npm run build:cards` |
| text-compiled effects | 9,200+ | the printed text → effect IR (`src/game/scripts/effects.json`) | `npm run effects:compile` |
| vanilla | the rest | no logic (Normal Monsters, and texts the compiler does not understand) | — |

The text compiler (`scripts/effect-compiler/`) reads the card text as clauses and produces an IR
(`trigger / cost / target / ops / condition / limit`); `src/game/scripting/ir-run.js` turns every IR entry into the
same `c:activate / c:ignition / c:quick / c:trigger / c:continuous` templates a Lua script would register, so both layers
share one runtime. A hand-written Lua script always replaces the compiled effects of the same card.

```
node scripts/compile-effects.mjs --card 55144522,82385847   # show the IR of a card (and what was not understood)
npm run effects:report                                       # coverage + most frequent unparsed sentences
npm run script:coverage                                       # cards with logic
```
To improve coverage, add a clause rule in `scripts/effect-compiler/actions.mjs` / `clauses.mjs`, or write a Lua script
for a single card (`npm run script:new -- <id>`). The IR shapes are documented at the top of `src/game/scripting/ir.js`.

## A script

```lua
card(55144522, "Pot of Greed", function(c)
  c:activate{
    description = "Draw 2 cards.",
    condition = function(g) return g:canDraw(g.player, 2) end,
    operation = function(g) g:draw(g.player, 2) end,
  }
end)
```
One `card(id, name, builder)` call per file (the file name must be `<id>.lua`). Local helper functions/constants may be declared above it.

### Effect kinds (methods of `c`)

| call | meaning | default range | speed |
|---|---|---|---|
| `c:activate{}` | Spell/Trap activation | `hand`, `set` | 1 (use `speed = 2` for Quick-Play/Trap, `3` for counters) |
| `c:ignition{}` | monster/grave effect you use in your Main Phase | `monster` | 1 |
| `c:quick{}` | usable on any priority, incl. opponent's turn | `monster` | 2 |
| `c:trigger{event = ...}` | "when/if X happens" | `monster`,`spell`,`field` | 1 (`speed = 2` for set Traps) |
| `c:continuous{}` | always-on stat / rule modifier | `monster`,`spell`,`field` | - |

Fields (all optional except where noted):

| field | |
|---|---|
| `description` | text shown in the UI and prompts |
| `range` | where the card must be: `"hand" "monster" "spell" "field" "set" "grave" "banished" "deck" "extra"` (`"set"` = face-down Spell/Trap) |
| `event` | trigger only (string or list), see events below |
| `condition(g)` | **synchronous**, returns true if the effect may be used now |
| `cost(g)` | pay the cost; `return false` cancels the activation |
| `target(g)` | choose targets (`g:selectTargets`); `return false` cancels |
| `operation(g)` | what happens on resolution |
| `mandatory = true` | trigger is not optional (no yes/no prompt) |
| `limit = {count=1, per="turn"\|"duel", scope="name"\|"card"}` | once-per-turn style limits |
| `stays = true` | a Normal Spell/Trap that stays on the field after resolving |
| `stat = {atk = 500, def = function(g, target) ... end}` | continuous: stat modifier |
| `props = {"cannot_attack"}` | continuous: rule flags (below) |
| `appliesTo(g, target)` | continuous: which cards are affected (default: the card itself) |

Rules of the engine you get for free: Normal/Quick-Play Spells and Normal Traps go to the Graveyard after resolving (unless
Continuous/Field/Equip or `stays`); Traps cannot be used the turn they were Set; effects respond on a **chain** (LIFO) with response
windows for the opponent; triggers form a chain turn-player first; costs/targets cancel cleanly; chosen targets must still be in place
on resolution.

### Events (`c:trigger{event = ...}`)

`normal_summoned` `special_summoned` `flip_summoned` (`summoned` = any of these) · `flipped` · `set` · `sent_to_grave` · `destroyed` ·
`banished` · `left_field` · `added_to_hand` `returned_to_hand` `drawn` (`moved_to_hand` = any) · `returned_to_deck` · `attack_declared` ·
`battle_destroyed` · `battle_end` · `damage_dealt` `recovered` `lp_changed` · `phase_start` (`g.event.phase`) · `turn_start` · `turn_end`

`g.event` has: `name`, `card` / `cards` (card handles), `from` (`"hand" "monster" "spell" "field" "grave" "deck" ...`), `reason`
(`"battle" "effect" "cost" "discard" "tribute" "rule"`), `player`, `amount`, `by`, `target`, `attacker`, `phase`.

### Rule flags (`props` / `g:addProp`)

`cannot_attack` · `cannot_change_position` · `cannot_be_targeted` · `indestructible_battle` · `indestructible_effect` · `negate_traps`
(no `appliesTo` = global, used by Jinzo)

## `g` - the game API

Properties (no parentheses): `g.player` `g.opponent` `g.card` `g.turn` `g.turnPlayer` `g.isMyTurn` `g.phase` (`"main1" "battle" "main2" "end"...`)
`g.isMainPhase` `g.isBattlePhase` `g.event` `g.eventCard` `g.eventCards` `g.targets` `g.attack` (`{attacker, target, player}` during a battle)
`g.chainLink` (the link you respond to: `{card, player}`) `g.chain`.

Queries: `g:cards{player = "me"|"opponent"|"both"|id, location = "hand"|{"monster","spell"}, filter = fn, faceUp = bool, kind = "monster"|"spell"|"trap"|"spelltrap"}` ·
`g:hand(p, filter)` `g:monsters(p, filter)` `g:spellTraps(p, filter)` `g:grave(p, filter)` `g:banished(p, filter)` `g:deck(p, filter)` `g:extraDeck(p, filter)`
`g:fieldSpell(p)` · `g:deckTop(p, n)` · `g:find(uid)` · `g:lp(p)` `g:deckCount(p)` `g:freeMonsterZones(p)` `g:freeSpellZones(p)` `g:canDraw(p, n)`.
(`p` defaults to `g.player`.)

Actions: `g:draw(p, n)` `g:mill(p, n)` `g:damage(p, n, {reason})` `g:heal(p, n)` `g:setLP(p, n)` · `g:destroy(cards)` `g:sendToGrave(cards)` `g:discard(cards, {reason})`
`g:banish(cards, {faceDown})` `g:toHand(cards)` `g:toDeck(cards, {position = "top"|"bottom"|"shuffle"})` `g:specialSummon(card, {player, position, faceUp})`
`g:changePosition(card, "attack"|"defense")` `g:flipFaceUp(card)` `g:shuffle(p)` `g:reveal(cards)` ·
`g:modifyStat(card, {atk = 500, def = 0}, {duration = "end_turn"|"end_phase"|"permanent"})` `g:addProp(card, prop, {duration})` ·
`g:negate(link, {destroy})` `g:negateAttack()` `g:noBattleDamage(p)` · `g:setFlag(card, key, value)` `g:flag(card, key)` · `g:setTargets(cards)` `g:log(text)`.
`destroy/sendToGrave/banish/toHand/...` accept one card or a list and return the cards that actually moved (indestructible ones are skipped).

Prompts (these suspend the effect until the player answers; AI players are answered automatically):
`g:selectCards{player, from = cards, min = 1, max = 1, title}` → list · `g:selectTargets{...}` (same, skips untargetable cards, remembers the choice in `g.targets`) ·
`g:confirm(player, text)` → boolean · `g:selectOption(player, {"a","b"}, text)` → 1-based position of the chosen option · `g:selectPosition(player, card)` → `"attack"|"defense"`.

Card handle (what lists contain): `uid id name desc level race attribute atk def baseAtk baseDef location controller owner faceUp faceDown position onField summonedThisTurn setThisTurn subtype` and
`isMonster() isSpell() isTrap() isNormal() isEffect() isFusion() isSynchro() isXyz() isLink() isRitual() isContinuous() isQuickPlay() isFieldSpell() isExtraDeckMonster() typeIncludes("Tuner") inAttackPosition() inDefensePosition()`.
`atk`/`def` are the **current** values (continuous effects and modifiers applied); `baseAtk`/`baseDef` are printed.

## The Lua subset

Supported: `local`, assignment (also `a, b = b, a`), `if/elseif/else`, `while`, `repeat/until`, numeric `for`, `for k, v in ipairs(t)` / `pairs(t)`, `break`,
`return` (one value), `local function`, closures, tables (**either** list `{1, 2}` **or** record `{a = 1}`, not mixed), `#t`, `..`, `// % ^`, `and/or/not`,
`nil/true/false`, `math.floor/ceil/abs/max/min/sqrt/random/huge`, `table.insert/remove/sort/concat`, `string.format/upper/lower/rep`, `tostring tonumber type error assert`.

Differences from "real" Lua worth knowing:

* Truthiness is **Lua's**: only `nil` and `false` are false (`0` and `""` are true). The compiler emits the right JS for it.
* Lists are **1-based** (`t[1]` is the first card); the compiler translates indexes. API lists are normal Lua lists.
* Not supported (compile error with line number): `goto`, varargs `...`, metatables, coroutines, multiple return values, integer/bit operators,
  string methods via `s:upper()`, `require`/globals. Keep scripts ASCII.
* `condition`, `filter`, `appliesTo` run synchronously: they may not call `selectCards/confirm/...` (compile error).
* Any function that (indirectly) calls a prompt becomes `async` and its callers are awaited automatically.
* `until` is a Lua keyword: durations are `{duration = "end_turn"}`.

## Patterns

*Search the deck* - see `32807846.lua`. *Equip* (flag the target, continuous stat, destroy on leave) - `65169794.lua`. *Counter a chain link* -
`77414722.lua`. *Respond to an attack* - `44095762.lua` (a set Trap is a `trigger` with `range = {"set"}`, `speed = 2`). *Lingering Spell with a
counter* - `72302403.lua`. *Continuous stat from other cards* - `38033121.lua`. *Cost + once per turn*: `cost = function(g) ... end, limit = {count = 1}`.

## Testing a script

`src/game/scripting/testkit.js` builds a real duel: put cards anywhere, queue answers for prompts, run actions, assert. See `tests/cards.test.mjs`.

```js
const s = await Sim.create();
const bug = s.give(1, 54652250, 'monster', { faceUp: false });
const victim = s.give(2, 89631139, 'monster');
s.answer(s.pick(victim));                 // answer to the next prompt
await s.flipSummon(1, bug);
assert.equal(s.where(victim), 'grave');
```

## Browser bundle

`public/js/cards.bundle.js` (≈26 KB minified) contains all compiled scripts and runtime helpers with no Node dependencies
(`window.CardScripts`). The server stays authoritative for duels (it must, for PvP); the card inspector reads effect texts from
`public/card-scripts.json`, generated by the same build.

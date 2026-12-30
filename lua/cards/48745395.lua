-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(48745395, "Labrynth Archfiend", function(c)
  c:ignition{ range = { "monster" }, description = "Your opponent's monsters cannot target Fiend monsters for attacks, except \"Labrynth Archfiend\".", limit = { count = 1, per = "turn", scope = "name", group = "shared" }, operation = function(g) kit.op(g, { op = "addProp", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } }, prop = "cannot_attack", dur = "end_turn" }) end }
  c:ignition{ range = { "hand" }, description = "You can Special Summon this card from your hand.", condition = function(g) return kit.check_cond(g, { t = "chain", kind = "trap" }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)

-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(18861006, "Crimson Firewing Pegasus", function(c)
  c:ignition{ range = { "hand" }, description = "you can Special Summon this card (from your hand), and if you do, it can attack directly this turn.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "controlCompare", who = "opponent", filter = { kind = "monster", where = "monster" }, op = ">" }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)

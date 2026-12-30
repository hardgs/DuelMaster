-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(32349062, "D/D Dog", function(c)
  c:ignition{ range = { "spell" }, description = "negate its effects until the end of this turn", limit = { count = 1, per = "turn", scope = "name" }, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "opponent", filter = { where = "field", who = "opponent", kind = "monster", isXyz = true } }) end, operation = function(g) kit.op(g, { op = "addProp", sel = { t = "target" }, prop = "negated_effects", dur = "end_turn" }) kit.op(g, { op = "destroy", sel = { t = "self" } }) end }
end)

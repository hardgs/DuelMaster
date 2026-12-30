-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(19096726, "Tri-Brigade Mercourier", function(c)
  c:quick{ range = { "monster" }, speed = 2, description = "negate that effect.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "chain", who = "opponent", kind = "monster" }) end, operation = function(g) kit.op(g, { op = "addProp", sel = { t = "target" }, prop = "negated_effects", dur = "end_turn" }) end }
end)

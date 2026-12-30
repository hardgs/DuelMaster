-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(40366667, "Dominus Impulse", function(c)
  c:activate{ range = { "set" }, speed = 3, description = "Negate that effect, then if you have a Trap in your GY", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "and", c = { { t = "control", who = "opponent", filter = { where = "field", who = "both", kind = "any" }, n = { min = 1, max = 1 } }, { t = "chain", kind = "monster" } } }) end, operation = function(g) kit.op(g, { op = "addProp", sel = { t = "target" }, prop = "negated_effects", dur = "end_turn" }) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)

-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(29616929, "Traptrix Trap Hole Nightmare", function(c)
  c:activate{ range = { "set" }, speed = 3, description = "Negate that effect", condition = function(g) return kit.check_cond(g, { t = "chain", who = "opponent", kind = "monster" }) end, operation = function(g) kit.op(g, { op = "addProp", sel = { t = "target" }, prop = "negated_effects", dur = "end_turn" }) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)

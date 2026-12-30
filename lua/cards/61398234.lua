-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(61398234, "Gate Guardian of Wind and Water", function(c)
  c:ignition{ range = { "monster" }, description = "You can negate that effect.", limit = { count = 2, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "addProp", sel = { t = "target" }, prop = "negated_effects", dur = "end_turn" }) end }
end)

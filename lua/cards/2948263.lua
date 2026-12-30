-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(2948263, "Gogogo Golem - Golden Form", function(c)
  c:quick{ range = { "monster" }, description = "negate that effect.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "addProp", sel = { t = "target" }, prop = "negated_effects", dur = "end_turn" }) end }
end)

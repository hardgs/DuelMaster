-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(29095457, "Primite Drillbeam", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "negate its effects", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "addProp", sel = { t = "target" }, prop = "negated_effects", dur = "end_turn" }) kit.op(g, { op = "banish", sel = { t = "target" }, faceDown = false }) end }
end)

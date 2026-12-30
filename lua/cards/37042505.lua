-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(37042505, "Everlasting Alloy", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Negate that effect.", condition = function(g) return kit.check_cond(g, { t = "and", c = { { t = "control", who = "me", filter = { where = "field", who = "both", kind = "any", names = { "jinzo" } }, n = { min = 1, max = 1 } }, { t = "chain", kind = "monster" } } }) end, operation = function(g) kit.op(g, { op = "addProp", sel = { t = "target" }, prop = "negated_effects", dur = "end_turn" }) end }
end)

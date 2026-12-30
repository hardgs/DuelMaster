-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(303660, "Amplifier", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "destroy the equipped monster.", condition = function(g) return kit.check_cond(g, { t = "and", c = { { t = "equipped" }, { t = "event", event = "left_field" } } }) end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "equipped" } }) end }
end)

-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(19406822, "Kotodama", function(c)
  c:ignition{ range = { "monster" }, description = "destroy those monsters.", condition = function(g) return kit.check_cond(g, { t = "control", who = "me", filter = { where = "field", who = "both", kind = "monster", faceUp = true }, n = { min = 1, max = 1 } }) end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)

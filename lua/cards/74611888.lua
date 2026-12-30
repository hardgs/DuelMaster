-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(74611888, "Turnabout", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Change all monsters on the field to face-down Defense Position.", condition = function(g) return kit.check_cond(g, { t = "control", who = "me", filter = { where = "field", who = "both", kind = "monster", faceUp = true }, n = { min = 1, max = 1 } }) end, operation = function(g) kit.op(g, { op = "changePos", sel = { t = "cards", who = "both", where = "monster", filter = { where = "field", who = "both", kind = "monster", faceUp = false, pos = "defense" }, n = { min = 1, max = 99, all = true } }, pos = "facedown" }) end }
end)

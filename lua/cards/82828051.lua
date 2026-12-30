-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(82828051, "Earthquake", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Change all face-up monsters on the field to Defense Position.", operation = function(g) kit.op(g, { op = "changePos", sel = { t = "cards", who = "both", where = "monster", filter = { where = "field", who = "both", kind = "monster", faceUp = true, pos = "defense" }, n = { min = 1, max = 99, all = true } }, pos = "defense" }) end }
end)

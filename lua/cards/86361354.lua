-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(86361354, "Tribe-Shocking Virus", function(c)
  c:ignition{ range = { "monster" }, description = "destroy all face-up monsters on the field with the same Type as that monster.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { where = "field", who = "both", kind = "monster", faceUp = true }, n = { min = 1, max = 99, all = true } } }) end }
end)

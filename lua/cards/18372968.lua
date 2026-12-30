-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(18372968, "Razor Lizard", function(c)
  c:ignition{ range = { "monster" }, description = "destroy the monster immediately with this card's effect without flipping it face-up or applying damage calculation.", condition = function(g) return kit.check_cond(g, { t = "control", who = "me", filter = { where = "field", who = "both", kind = "monster", faceUp = false, pos = "defense", race = "Reptile" }, n = { min = 1, max = 1 } }) end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)

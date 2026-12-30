-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(16947147, "Speedroid Menko", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon this card in Attack Position", operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) kit.op(g, { op = "changePos", sel = { t = "cards", who = "opponent", where = "monster", filter = { where = "field", who = "opponent", kind = "monster", faceUp = true, pos = "defense" }, n = { min = 1, max = 99, all = true } }, pos = "defense" }) end }
end)

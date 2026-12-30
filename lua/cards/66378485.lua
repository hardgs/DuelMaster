-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(66378485, "Neo Flamvell Origin", function(c)
  c:ignition{ range = { "hand" }, description = "you can Special Summon this card from your hand.", condition = function(g) return kit.check_cond(g, { t = "control", who = "opponent", filter = { where = "grave", who = "opponent", kind = "monster", faceUp = true, names = { "flamvell" }, exclude = "neo flamvell origin" }, n = { min = 3, max = 99, minOnly = true } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)

-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(35866404, "Grandram", function(c)
  c:ignition{ range = { "monster" }, description = "you can Special Summon this card (from your hand) in face-up Attack Position.", condition = function(g) return kit.check_cond(g, { t = "control", who = "opponent", filter = { where = "field", who = "both", kind = "monster", faceUp = true, isXyz = true }, n = { min = 1, max = 1 } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)

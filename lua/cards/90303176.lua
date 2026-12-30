-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(90303176, "Silent Angler", function(c)
  c:ignition{ range = { "hand" }, description = "you can Special Summon this card (from your hand), but you cannot Special Summon monsters from your hand for the rest of this turn.", condition = function(g) return kit.check_cond(g, { t = "control", who = "me", filter = { where = "field", who = "both", kind = "monster", attribute = "WATER" }, n = { min = 1, max = 1 } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)

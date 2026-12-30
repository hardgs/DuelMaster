-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(19680539, "Noble Knight Gawayn", function(c)
  c:ignition{ range = { "monster" }, description = "you can Special Summon this card (from your hand) in Defense Position.", condition = function(g) return kit.check_cond(g, { t = "control", who = "me", filter = { where = "field", who = "both", kind = "monster", attribute = "LIGHT", isNormal = true }, n = { min = 1, max = 1 } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)

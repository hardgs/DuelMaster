-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(53753697, "Zoa the Fiendish Beast", function(c)
  c:ignition{ range = { "hand" }, description = "You can Special Summon this card in Defense Position, then if \"Max Metalmorph\" is not in your GY", condition = function(g) return kit.check_cond(g, { t = "and", c = { { t = "control", who = "opponent", filter = { where = "field", who = "both", kind = "monster" }, n = { min = 1, max = 1 } }, { t = "selfLocation", where = "hand" } } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "defense" }) end }
end)

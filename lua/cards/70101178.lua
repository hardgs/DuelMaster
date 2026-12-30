-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(70101178, "Panther Shark", function(c)
  c:ignition{ range = { "hand" }, description = "you can Special Summon this card (from your hand).", condition = function(g) return kit.check_cond(g, { t = "and", c = { { t = "control", who = "opponent", filter = { where = "field", who = "both", kind = "monster" }, n = { min = 2, max = 99, minOnly = true } }, { t = "control", who = "me", filter = { where = "field", who = "both", kind = "any", names = { "eagle shark" } }, n = { min = 1, max = 1 } } } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)

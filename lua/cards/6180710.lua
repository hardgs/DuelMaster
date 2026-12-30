-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(6180710, "Dream Shark", function(c)
  c:ignition{ range = { "hand" }, description = "You can Special Summon this card from your hand.", condition = function(g) return kit.check_cond(g, { t = "control", who = "me", filter = { where = "field", who = "me", kind = "monster", attribute = "WATER" }, n = { min = 0, max = 0 } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
  c:ignition{ range = { "hand" }, description = "You can Special Summon this card, and if you do, make that effect damage to you 0.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)

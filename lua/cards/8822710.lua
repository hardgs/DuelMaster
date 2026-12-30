-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(8822710, "Ally of Justice Cosmic Gateway", function(c)
  c:ignition{ range = { "hand" }, description = "you can Special Summon this card from your hand.", condition = function(g) return kit.check_cond(g, { t = "control", who = "opponent", filter = { where = "field", who = "both", kind = "monster", attribute = "LIGHT" }, n = { min = 2, max = 99, minOnly = true } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)

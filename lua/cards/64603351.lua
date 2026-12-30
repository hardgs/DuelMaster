-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(64603351, "Levia-Dragon of Atlantis - Daedalus", function(c)
  c:ignition{ range = { "hand" }, description = "You can Special Summon this card from your hand.", condition = function(g) return kit.check_cond(g, { t = "control", who = "me", filter = { where = "field", who = "both", kind = "any", names = { "atlantis, city of the sea dragon" } }, n = { min = 1, max = 1 } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)

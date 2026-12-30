-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(66362965, "The Fiend Megacyber", function(c)
  c:ignition{ range = { "hand" }, description = "you can Special Summon this card (from your hand).", condition = function(g) return kit.check_cond(g, { t = "control", who = "opponent", filter = { where = "field", who = "me", kind = "monster" }, n = { min = 2, max = 2 } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)

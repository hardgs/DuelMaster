-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(14763299, "Solo the Melodious Songstress", function(c)
  c:ignition{ range = { "hand" }, description = "you can Special Summon this card (from your hand).", condition = function(g) return kit.check_cond(g, { t = "control", who = "opponent", filter = { where = "field", who = "me", kind = "monster" }, n = { min = 1, max = 1 } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 \"Melodious\" monster from your Deck, except \"Solo the Melodious Songstress\".", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "melodious" }, exclude = "solo the melodious songstress" }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)

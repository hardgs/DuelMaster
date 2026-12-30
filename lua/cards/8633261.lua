-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(8633261, "Ice Ryzeal", function(c)
  c:ignition{ range = { "hand" }, description = "You can Special Summon this card (from your hand) by sending 1 card from your hand or field to the GY.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 \"Ryzeal\" monster from your Deck, except \"Ice Ryzeal\".", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "ryzeal" }, exclude = "ice ryzeal" }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)

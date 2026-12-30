-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(14677495, "Tanngnjostr of the Nordic Beasts", function(c)
  c:ignition{ range = { "hand" }, description = "You can Special Summon this card from your hand.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 \"Nordic Beast\" monster from your Deck in Defense Position, except \"Tanngnjostr of the Nordic Beasts\".", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", pos = "defense", names = { "nordic beast" }, exclude = "tanngnjostr of the nordic beasts" }, n = { min = 1, max = 1 } }, pos = "defense" }) end }
end)

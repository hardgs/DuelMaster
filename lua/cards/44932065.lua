-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(44932065, "Predaplant Byblisp", function(c)
  c:ignition{ range = { "monster" }, description = "You can add 1 \"Predaplant\" monster from your Deck to your hand, except \"Predaplant Byblisp\".", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "predaplant" }, exclude = "predaplant byblisp" }, n = { min = 1, max = 1 } }, reveal = true }) end }
  c:ignition{ range = { "grave" }, description = "You can Special Summon this card from your GY, but banish it when it leaves the field.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)

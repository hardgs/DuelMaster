-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(11759079, "Dual Avatar Feet - Kokoku", function(c)
  c:ignition{ range = { "monster" }, description = "You can add 1 \"Dual Avatar\" Trap from your Deck to your hand.", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "dual avatar" } }, n = { min = 1, max = 1 } }, reveal = true }) end }
  c:ignition{ range = { "hand" }, description = "You can Special Summon this card from your hand", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)

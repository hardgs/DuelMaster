-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(55276522, "Ryu-Ge War Zone", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "You can Special Summon 3 \"Ryu-Ge\" monsters with different Types, 1 each from your Deck, GY, and banishment.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "chain" }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "ryu-ge" } }, n = { min = 3, max = 3 } }, pos = "attack" }) end }
end)

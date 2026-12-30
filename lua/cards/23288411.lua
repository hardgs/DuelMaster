-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(23288411, "Mementoal Tecuhtlica - Combined Creation", function(c)
  c:quick{ range = { "monster" }, speed = 2, description = "You can Special Summon 1 \"Memento\" monster from your hand or GY.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "chain", who = "opponent" }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", names = { "memento" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)

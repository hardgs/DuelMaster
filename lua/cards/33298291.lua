-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(33298291, "Dances with Beasts", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Special Summon 3 monsters with different original names in Attack Position, 1 each from your hand, Deck, and GY.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "attack", who = "opponent" }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", pos = "attack" }, n = { min = 3, max = 3 } }, pos = "attack" }) end }
end)

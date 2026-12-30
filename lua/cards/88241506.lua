-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(88241506, "Maiden with Eyes of Blue", function(c)
  c:quick{ range = { "monster" }, speed = 2, description = "You can Special Summon 1 \"Blue-Eyes White Dragon\" from your hand, Deck, or GY.", condition = function(g) return kit.check_cond(g, { t = "chain" }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", names = { "blue-eyes white dragon" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
  c:quick{ range = { "monster" }, speed = 2, description = "You can negate the attack", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "chain" }) end, operation = function(g) kit.op(g, { op = "negateAttack" }) end }
end)

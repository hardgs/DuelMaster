-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(60203670, "Gold Pride - Eliminator", function(c)
  c:ignition{ range = { "hand" }, description = "You can Special Summon this card from your hand.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "lpCompare", op = "<" }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) kit.op(g, { op = "summon", sel = { t = "search", who = "both", where = "banished", filter = { where = "banished", who = "both", kind = "monster", attribute = "DARK", names = { "gold pride token" }, exclude = "for a", atk = 0, isToken = true }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)

-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(27001740, "Farm Delivery", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "shuffle them into the Deck.", condition = function(g) return kit.check_cond(g, { t = "control", who = "me", filter = { where = "field", who = "both", kind = "monster", isNormal = true }, n = { min = 1, max = 1 } }) end, target = function(g) return kit.target(g, { t = "target", n = { min = 0, max = 3 }, where = "banished", who = "me", filter = { where = "banished", who = "me", kind = "monster", isNormal = true } }) end, operation = function(g) kit.op(g, { op = "toDeck", sel = { t = "target" }, pos = "shuffle" }) end }
end)

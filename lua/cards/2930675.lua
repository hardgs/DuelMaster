-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(2930675, "World Legacy Key", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "add it to your hand.", condition = function(g) return kit.check_cond(g, { t = "chain" }) end, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "banished", who = "me", filter = { where = "banished", who = "me", kind = "monster", names = { "mekk-knight" } } }) end, operation = function(g) kit.op(g, { op = "toHand", sel = { t = "target" } }) end }
end)

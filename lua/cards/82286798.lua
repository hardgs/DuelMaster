-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(82286798, "Kashtira Akstra", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "add it to your hand.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "and", c = { { t = "event", event = "destroyed" }, { t = "event", event = { "banished" } } } }) end, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "banished", who = "me", filter = { where = "banished", who = "me", kind = "monster", names = { "visas starfrost" } } }) end, operation = function(g) kit.op(g, { op = "toHand", sel = { t = "target" } }) end }
end)

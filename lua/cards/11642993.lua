-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(11642993, "S-Force World Sorting", function(c)
  c:activate{ range = { "set" }, speed = 3, description = "banish it", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "and", c = { { t = "chain", kind = "monster" }, { t = "event", event = "banished" } } }) end, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "opponent", filter = { where = "grave", who = "opponent", kind = "monster" } }) end, operation = function(g) kit.op(g, { op = "banish", sel = { t = "target" }, faceDown = false }) end }
end)

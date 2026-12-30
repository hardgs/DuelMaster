-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(64014615, "Pot of Acquisitiveness", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "draw 1 card.", limit = { count = 1, per = "turn", scope = "name" }, target = function(g) return kit.target(g, { t = "target", n = { min = 3, max = 3 }, where = "banished", who = "both", filter = { where = "banished", who = "both", kind = "monster" } }) end, operation = function(g) kit.op(g, { op = "draw", n = 1, who = "me" }) end }
end)

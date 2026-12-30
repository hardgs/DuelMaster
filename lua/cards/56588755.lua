-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(56588755, "Dogmatika Genesis", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "and if you do, negate the effects of that monster your opponent controls.", limit = { count = 1, per = "turn", scope = "name" }, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "banished", who = "opponent", filter = { where = "banished", who = "opponent", kind = "monster", isEffect = true, isLink = true } }) end, operation = function(g) kit.op(g, { op = "negate", destroy = false }) end }
end)

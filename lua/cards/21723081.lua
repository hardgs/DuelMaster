-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(21723081, "XYZ Hyper Cannon", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "and if you do, draw 1 card.", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "banished", who = "me", filter = { where = "banished", who = "me", kind = "monster" } }) end, operation = function(g) kit.op(g, { op = "draw", n = 1, who = "me" }) end }
  c:activate{ description = "destroy those cards.", limit = { count = 1, per = "turn", scope = "name" }, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "opponent", filter = { where = "field", who = "opponent", kind = "any" } }) end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)

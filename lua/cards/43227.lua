-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(43227, "Magnum the Reliever", function(c)
  c:ignition{ range = { "monster" }, description = "draw 1 card.", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { where = "grave", who = "me", kind = "monster", names = { "polymerization" } } }) end, operation = function(g) kit.op(g, { op = "draw", n = 1, who = "me" }) end }
  c:ignition{ range = { "monster" }, description = "destroy it.", limit = { count = 1, per = "turn", scope = "name" }, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "both", filter = { where = "field", who = "both", kind = "any" } }) end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)

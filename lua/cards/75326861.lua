-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(75326861, "Dark Highlander", function(c)
  c:ignition{ range = { "monster" }, description = "and if you do, inflict 400 damage to your opponent for each card destroyed.", limit = { count = 1, per = "turn", scope = "name" }, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "opponent", filter = { where = "field", who = "opponent", kind = "monster" } }) end, operation = function(g) kit.op(g, { op = "damage", n = 400, who = "opponent" }) end }
end)

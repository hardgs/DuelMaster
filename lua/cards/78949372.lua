-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(78949372, "Majespecter Supercell", function(c)
  c:ignition{ range = { "monster" }, description = "draw 1 card.", limit = { count = 1, per = "turn", scope = "name" }, target = function(g) return kit.target(g, { t = "target", n = { min = 5, max = 5 }, where = "grave", who = "me", filter = { where = "grave", who = "me", kind = "monster", names = { "majespecter" } } }) end, operation = function(g) kit.op(g, { op = "draw", n = 1, who = "me" }) end }
end)

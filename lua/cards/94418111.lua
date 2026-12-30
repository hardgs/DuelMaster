-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(94418111, "Magical Musketeer Wild", function(c)
  c:quick{ range = { "monster" }, speed = 2, description = "draw 1 card.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "chain", kind = "spell" }) end, target = function(g) return kit.target(g, { t = "target", n = { min = 3, max = 3 }, where = "grave", who = "me", filter = { where = "grave", who = "me", kind = "monster", names = { "magical musket" } } }) end, operation = function(g) kit.op(g, { op = "draw", n = 1, who = "me" }) end }
end)

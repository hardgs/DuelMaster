-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(8643186, "D/D Recruits", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "add those cards to your hand.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "controlCompare", who = "opponent", filter = { kind = "monster", where = "monster" }, op = ">" }) end, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 99 }, where = "grave", who = "me", filter = { where = "grave", who = "me", kind = "monster", attribute = "DARK", names = { "d/d" } } }) end, operation = function(g) kit.op(g, { op = "toHand", sel = { t = "target" } }) end }
end)

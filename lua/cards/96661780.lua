-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(96661780, "Riryoku Guardian", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "halve your opponent's LP, then that monster gains ATK equal to your opponent's LP.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "lpCompare", op = "<" }) end, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "me", filter = { where = "field", who = "me", kind = "monster", names = { "gate guardian" } } }) end, operation = function(g) kit.op(g, { op = "halveLp", who = "opponent" }) end }
end)

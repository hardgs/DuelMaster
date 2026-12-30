-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(92266279, "Humid Winds", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "You can pay 1000 LP;", cost = function(g) if kit.pay(g, { op = "payLp", n = 1000 }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "aroma" } }, n = { min = 1, max = 1 } }, reveal = true }) end }
  c:activate{ description = "You can gain 500 LP.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "lpCompare", op = "<" }) end, operation = function(g) kit.op(g, { op = "heal", n = 500, who = "me" }) end }
end)

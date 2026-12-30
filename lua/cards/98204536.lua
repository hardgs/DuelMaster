-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(98204536, "Chronomaly Temple - Trilithon", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "You can pay 500 LP;", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "and", c = { { t = "control", who = "me", filter = { where = "field", who = "me", kind = "monster", names = { "chronomaly" } }, n = { min = 0, max = 0 } }, { t = "chain", kind = "monster" } } }) end, cost = function(g) if kit.pay(g, { op = "payLp", n = 500 }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "toGrave", sel = { t = "self" } }) end }
end)

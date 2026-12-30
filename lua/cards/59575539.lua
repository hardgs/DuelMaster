-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(59575539, "Krebons", function(c)
  c:quick{ range = { "monster" }, speed = 2, description = "You can pay 800 LP;", condition = function(g) return kit.check_cond(g, { t = "chain" }) end, cost = function(g) if kit.pay(g, { op = "payLp", n = 800 }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "negateAttack" }) end }
end)

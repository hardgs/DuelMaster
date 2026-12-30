-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(49868263, "Ryu Senshi", function(c)
  c:quick{ range = { "monster" }, speed = 2, description = "You can pay 1000 LP;", condition = function(g) return kit.check_cond(g, { t = "chain", kind = "trap" }) end, cost = function(g) if kit.pay(g, { op = "payLp", n = 1000 }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "addProp", sel = { t = "target" }, prop = "negated_effects", dur = "end_turn" }) kit.op(g, { op = "negate", destroy = false }) end }
end)

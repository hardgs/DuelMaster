-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(78114463, "Solemn Accusation", function(c)
  c:activate{ range = { "set" }, speed = 3, description = "Pay 1500 LP;", condition = function(g) return kit.check_cond(g, { t = "chain", kind = "spell" }) end, cost = function(g) if kit.pay(g, { op = "payLp", n = 1500 }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "negate", destroy = false }) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
  c:activate{ description = "Pay 3000 LP;", cost = function(g) if kit.pay(g, { op = "payLp", n = 3000 }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "negate", destroy = false }) kit.op(g, { op = "banish", sel = { t = "target" }, faceDown = false }) end }
end)

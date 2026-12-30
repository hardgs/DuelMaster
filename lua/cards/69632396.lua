-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(69632396, "Goblin Out of the Frying Pan", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Pay 500 Life Points.", cost = function(g) if kit.pay(g, { op = "payLp", n = 500 }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "negate", destroy = false }) end }
end)

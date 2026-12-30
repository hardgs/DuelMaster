-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(11705261, "Xyz Change Tactics", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "You can pay 500 LP;", cost = function(g) if kit.pay(g, { op = "payLp", n = 500 }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "draw", n = 1, who = "me" }) end }
end)

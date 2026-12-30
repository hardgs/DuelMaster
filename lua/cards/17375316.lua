-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(17375316, "Confiscation", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Pay 1000 Life Points.", cost = function(g) if kit.pay(g, { op = "payLp", n = 1000 }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "revealHand", who = "opponent" }) end }
end)

-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(43262273, "Appointer of the Red Lotus", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Pay 2000 Life Points and reveal all cards in your hand.", cost = function(g) if kit.pay(g, { op = "payLp", n = 2000 }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "revealHand", who = "opponent" }) end }
end)

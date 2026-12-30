-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(30915572, "Gallis the Star Beast", function(c)
  c:ignition{ range = { "monster" }, description = "You can reveal this card in your hand;", cost = function(g) if kit.pay(g, { op = "revealSelf" }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "mill", n = 1, who = "me" }) end }
end)

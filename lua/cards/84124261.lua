-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(84124261, "Number 39: Utopia Roots", function(c)
  c:ignition{ range = { "monster" }, description = "You can detach 1 Xyz Material from this card;", cost = function(g) if kit.pay(g, { op = "detach", n = 1 }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "negateAttack" }) end }
end)

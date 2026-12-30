-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(92890308, "Morphtransition", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Negate the attack, and change the battle position of the selected \"Morphtronic\" monster.", operation = function(g) kit.op(g, { op = "negateAttack" }) end }
end)

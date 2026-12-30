-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(22991179, "Insect Neglect", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "negate the attack.", operation = function(g) kit.op(g, { op = "negateAttack" }) end }
end)

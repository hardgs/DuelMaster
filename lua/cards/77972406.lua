-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(77972406, "Ambush Fangs", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Negate the attack and end the Battle Phase.", operation = function(g) kit.op(g, { op = "negateAttack" }) end }
end)

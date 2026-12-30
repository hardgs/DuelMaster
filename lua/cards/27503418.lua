-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(27503418, "King's Synchro", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Negate the attack", operation = function(g) kit.op(g, { op = "negateAttack" }) end }
end)

-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(47873397, "Totem Pole", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "You can negate that attack", operation = function(g) kit.op(g, { op = "negateAttack" }) end }
end)

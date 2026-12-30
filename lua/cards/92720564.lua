-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(92720564, "Morphtronic Boomboxen", function(c)
  c:ignition{ range = { "monster" }, description = "You can negate the attack.", operation = function(g) kit.op(g, { op = "negateAttack" }) end }
end)

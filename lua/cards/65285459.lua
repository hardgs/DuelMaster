-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(65285459, "Sunavalon Dryanome", function(c)
  c:ignition{ range = { "monster" }, description = "You can negate the attack, and if you do, move that monster you control to another of your Main Monster Zones.", operation = function(g) kit.op(g, { op = "negateAttack" }) end }
end)

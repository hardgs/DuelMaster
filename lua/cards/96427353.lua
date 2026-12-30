-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(96427353, "Aqua Armor Ninja", function(c)
  c:ignition{ range = { "monster" }, description = "negate that attack.", operation = function(g) kit.op(g, { op = "negateAttack" }) end }
end)

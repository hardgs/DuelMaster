-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(3507053, "Appliancer Dryer Drake", function(c)
  c:ignition{ range = { "monster" }, description = "You can negate that attack.", operation = function(g) kit.op(g, { op = "negateAttack" }) end }
end)

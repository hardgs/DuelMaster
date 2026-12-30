-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(4280258, "Apollousa, Bow of the Goddess", function(c)
  c:ignition{ range = { "monster" }, description = "and if you do, negate the activation.", operation = function(g) kit.op(g, { op = "negate", destroy = false }) end }
end)

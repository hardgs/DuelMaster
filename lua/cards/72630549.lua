-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(72630549, "Chaos Command Magician", function(c)
  c:ignition{ range = { "monster" }, description = "Negate the effect of a Monster Card that targets this 1 card.", operation = function(g) kit.op(g, { op = "negate", destroy = false }) end }
end)

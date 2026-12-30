-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(45037489, "Chevalier de Fleur", function(c)
  c:ignition{ range = { "monster" }, description = "you can negate the activation and destroy that card.", operation = function(g) kit.op(g, { op = "negate", destroy = false }) end }
end)

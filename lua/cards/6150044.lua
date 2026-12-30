-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(6150044, "Arcana Knight Joker", function(c)
  c:ignition{ range = { "monster" }, description = "negate the effect.", operation = function(g) kit.op(g, { op = "negate", destroy = false }) end }
end)

-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(66235877, "Fiend Skull Dragon", function(c)
  c:ignition{ range = { "monster" }, description = "Negate the effects of Flip Effect Monsters.", operation = function(g) kit.op(g, { op = "negate", destroy = false }) end }
end)

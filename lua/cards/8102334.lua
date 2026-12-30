-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(8102334, "Gate Blocker", function(c)
  c:ignition{ range = { "monster" }, description = "Negate the effects of your opponent's Field Spells.", operation = function(g) kit.op(g, { op = "negate", destroy = false }) end }
end)

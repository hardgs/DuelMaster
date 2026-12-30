-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(61370518, "Skull Archfiend of Lightning", function(c)
  c:ignition{ range = { "monster" }, description = "negate the effect if you roll 1, 3, or 6, and if you do, destroy that card.", operation = function(g) kit.op(g, { op = "negate", destroy = false }) end }
end)

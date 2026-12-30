-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(28725004, "Tainted Wisdom", function(c)
  c:ignition{ range = { "monster" }, description = "Shuffle your Deck.", operation = function(g) kit.op(g, { op = "shuffle" }) end }
end)

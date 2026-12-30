-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(71829750, "Serpentine Princess", function(c)
  c:ignition{ range = { "monster" }, description = "shuffle your Deck.", operation = function(g) kit.op(g, { op = "shuffle" }) end }
end)

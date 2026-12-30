-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(15653824, "Skull Knight #2", function(c)
  c:ignition{ range = { "monster" }, description = "shuffle your Deck.", operation = function(g) kit.op(g, { op = "shuffle" }) end }
end)

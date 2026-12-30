-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(65984457, "Gladiator Beast Torax", function(c)
  c:ignition{ range = { "monster" }, description = "you can return it to the Deck to draw 1 card.", operation = function(g) kit.op(g, { op = "toDeck", sel = { t = "target" }, pos = "shuffle" }) end }
end)

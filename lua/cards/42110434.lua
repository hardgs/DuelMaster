-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(42110434, "Naturia Butterfly", function(c)
  c:ignition{ range = { "monster" }, description = "you can send the top card of your Deck to the Graveyard and negate that attack.", operation = function(g) kit.op(g, { op = "mill", n = 1, who = "me" }) end }
end)

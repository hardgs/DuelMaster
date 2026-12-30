-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(99284890, "Avatar of The Pot", function(c)
  c:ignition{ range = { "monster" }, description = "draw 3 cards from your Deck.", operation = function(g) kit.op(g, { op = "draw", n = 3, who = "me" }) end }
end)

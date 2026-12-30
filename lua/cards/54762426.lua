-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(54762426, "Treasure Map", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Draw 2 cards from your Deck and discard 1 card from your hand.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "draw", n = 2, who = "me" }) end }
end)

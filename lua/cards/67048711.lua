-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(67048711, "7", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "draw 3 cards from your Deck.", operation = function(g) kit.op(g, { op = "draw", n = 3, who = "me" }) end }
end)

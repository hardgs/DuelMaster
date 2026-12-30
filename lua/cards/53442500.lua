-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(53442500, "End of the Line", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Draw 2 cards, then, if your LP are lower than 10", operation = function(g) kit.op(g, { op = "draw", n = 2, who = "me" }) end }
end)

-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(40465719, "Common Charity", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Draw 2 cards", operation = function(g) kit.op(g, { op = "draw", n = 2, who = "me" }) end }
end)

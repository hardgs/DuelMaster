-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(37812118, "Cup of Ace", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Draw 2 cards.", operation = function(g) kit.op(g, { op = "draw", n = 2, who = "me" }) kit.op(g, { op = "draw", n = 2, who = "opponent" }) end }
end)

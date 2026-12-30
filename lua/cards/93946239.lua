-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(93946239, "Into the Void", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Draw 1 card, and if you do, during the End Phase of this turn", operation = function(g) kit.op(g, { op = "draw", n = 1, who = "me" }) end }
end)

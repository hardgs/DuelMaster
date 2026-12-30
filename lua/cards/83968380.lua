-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(83968380, "Jar of Greed", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Draw 1 card.", operation = function(g) kit.op(g, { op = "draw", n = 1, who = "me" }) end }
end)

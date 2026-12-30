-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(1539051, "Space Gift", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Draw 1 card for each different \"Neo-Spacian\" name on the monsters you control.", operation = function(g) kit.op(g, { op = "draw", n = 1, who = "me" }) end }
end)

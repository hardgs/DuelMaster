-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(41867019, "Mayakashi Mayhem", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Draw 1 card.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "draw", n = 1, who = "me" }) kit.op(g, { op = "damage", n = 800, who = "opponent" }) end }
end)

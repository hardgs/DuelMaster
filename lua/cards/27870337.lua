-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(27870337, "Solfachord Elegance", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "and if you do, draw 2 cards.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "draw", n = 2, who = "me" }) end }
end)

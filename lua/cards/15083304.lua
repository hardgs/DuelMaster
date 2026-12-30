-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(15083304, "Danger! Zone", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Draw 3 cards", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "draw", n = 3, who = "me" }) kit.op(g, { op = "discard", n = 2, who = "me" }) end }
end)

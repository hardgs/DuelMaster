-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(90615639, "Time Dimension Hole", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Shuffle your Deck", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "shuffle" }) end }
end)

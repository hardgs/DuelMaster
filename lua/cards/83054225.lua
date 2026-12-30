-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(83054225, "Scramble!! Scramble!!", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Shuffle them into the Deck during the End Phase.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "toDeck", sel = { t = "target" }, pos = "shuffle" }) end }
end)

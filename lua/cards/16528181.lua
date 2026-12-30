-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(16528181, "King's Sarcophagus", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "You can send 1 card from your hand to the GY;", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "discard", n = 1, who = "me" }) end }
end)

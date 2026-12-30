-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(22842126, "Pantheism of the Monarchs", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "draw 2 cards.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "draw", n = 2, who = "me" }) end }
end)

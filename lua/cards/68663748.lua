-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(68663748, "Fortune's Future", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "draw 2 cards.", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "banished", who = "me", filter = { where = "banished", who = "me", kind = "monster", names = { "fortune lady" } } }) end, operation = function(g) kit.op(g, { op = "draw", n = 2, who = "me" }) end }
end)

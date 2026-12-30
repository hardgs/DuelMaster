-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(33904024, "Shard of Greed", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "draw 2 cards.", condition = function(g) return kit.check_cond(g, { t = "event", event = "drawn", who = "me" }) end, operation = function(g) kit.op(g, { op = "draw", n = 2, who = "me" }) end }
end)

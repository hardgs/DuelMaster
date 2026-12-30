-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(94096018, "SPYGAL Misty", function(c)
  c:trigger{ range = { "monster" }, description = "and if you do, draw 1 card if it is a card of that type.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "normal_summoned", "special_summoned" } }) end, event = { "normal_summoned", "special_summoned" }, operation = function(g) kit.op(g, { op = "draw", n = 1, who = "me" }) end }
end)

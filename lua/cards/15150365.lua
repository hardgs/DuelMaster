-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(15150365, "White Magical Hat", function(c)
  c:trigger{ range = { "monster" }, description = "your opponent discards 1 card randomly from his/her hand.", condition = function(g) return kit.self_ok(g, "by") and kit.check_cond(g, { t = "event", event = "damage_dealt", reason = "battle", who = "opponent" }) end, mandatory = true, event = "damage_dealt", operation = function(g) kit.op(g, { op = "discardRandom", n = 1, who = "opponent" }) end }
end)

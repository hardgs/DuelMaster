-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(71107816, "The Bistro Butcher", function(c)
  c:trigger{ range = { "monster" }, description = "your opponent draws 2 cards.", condition = function(g) return kit.self_ok(g, "by") and kit.check_cond(g, { t = "event", event = "damage_dealt", reason = "battle", who = "opponent" }) end, mandatory = true, event = "damage_dealt", operation = function(g) kit.op(g, { op = "draw", n = 2, who = "opponent" }) end }
end)

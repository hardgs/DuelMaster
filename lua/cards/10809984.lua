-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(10809984, "Great Phantom Thief", function(c)
  c:trigger{ range = { "monster" }, description = "look at your opponent's hand", condition = function(g) return kit.self_ok(g, "by") and kit.check_cond(g, { t = "event", event = "damage_dealt", reason = "battle", who = "opponent" }) end, mandatory = true, event = "damage_dealt", operation = function(g) kit.op(g, { op = "revealHand", who = "opponent" }) end }
end)

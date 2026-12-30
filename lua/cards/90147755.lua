-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(90147755, "Lady Assailant of Flames", function(c)
  c:trigger{ range = { "monster" }, description = "inflict 800 damage to your opponent.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "flipped", "flip_summoned" } }) end, event = { "flipped", "flip_summoned" }, operation = function(g) kit.op(g, { op = "damage", n = 800, who = "opponent" }) end }
end)

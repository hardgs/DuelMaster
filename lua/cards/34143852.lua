-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(34143852, "Heroic Challenger - Extra Sword", function(c)
  c:trigger{ range = { "monster" }, description = "It gains 1000 ATK.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "special_summoned" } }) end, mandatory = true, event = "special_summoned", operation = function(g) kit.op(g, { op = "stat", sel = { t = "target" }, atk = 1000, def = 0, dur = "permanent" }) end }
end)

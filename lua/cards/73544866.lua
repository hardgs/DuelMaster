-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(73544866, "Guardian Baou", function(c)
  c:trigger{ range = { "grave" }, description = "It gains 1000 ATK.", condition = function(g) return kit.self_ok(g, "by") and kit.check_cond(g, { t = "event", event = "battle_destroyed" }) end, mandatory = true, event = "battle_destroyed", operation = function(g) kit.op(g, { op = "stat", sel = { t = "target" }, atk = 1000, def = 0, dur = "permanent" }) kit.op(g, { op = "negate", destroy = false }) end }
end)

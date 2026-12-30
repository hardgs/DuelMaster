-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(51085303, "Elemental HERO Poison Rose", function(c)
  c:trigger{ range = { "monster" }, description = "It gains 200 ATK and loses 200 DEF.", condition = function(g) return kit.self_ok(g, "by") and kit.check_cond(g, { t = "event", event = "damage_dealt", reason = "battle", who = "opponent" }) end, mandatory = true, event = "damage_dealt", operation = function(g) kit.op(g, { op = "stat", sel = { t = "target" }, atk = 200, def = 0, dur = "permanent" }) end }
end)

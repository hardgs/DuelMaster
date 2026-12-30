-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(50282757, "Evil HERO Infernal Sniper", function(c)
  c:trigger{ range = { "monster" }, description = "Inflict 1000 damage to your opponent.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = "phase_start", who = "both" }) and kit.check_cond(g, { t = "phase", phase = "standby", who = "both" }) end, mandatory = true, event = "phase_start", operation = function(g) kit.op(g, { op = "damage", n = 1000, who = "opponent" }) end }
end)

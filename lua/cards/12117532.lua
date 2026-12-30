-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(12117532, "Shattered Axe", function(c)
  c:trigger{ description = "It loses 500 ATK.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = "phase_start", who = "both" }) and kit.check_cond(g, { t = "phase", phase = "standby", who = "both" }) end, mandatory = true, event = "phase_start", operation = function(g) kit.op(g, { op = "stat", sel = { t = "target" }, atk = -500, def = 0, dur = "end_turn" }) kit.op(g, { op = "destroy", sel = { t = "self" } }) end }
end)

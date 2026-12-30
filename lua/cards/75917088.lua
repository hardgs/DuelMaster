-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(75917088, "Princess Pikeru", function(c)
  c:trigger{ range = { "monster" }, description = "gain 800 Life Points for each monster you control.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = "phase_start", who = "me" }) and kit.check_cond(g, { t = "phase", phase = "standby", who = "me" }) end, mandatory = true, event = "phase_start", operation = function(g) kit.op(g, { op = "heal", n = 800, who = "me" }) end }
end)

-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(54749427, "Destiny HERO - Defender", function(c)
  c:trigger{ range = { "monster" }, description = "Your opponent draws 1 card.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = "phase_start", who = "opponent" }) and kit.check_cond(g, { t = "phase", phase = "standby", who = "opponent" }) end, mandatory = true, event = "phase_start", operation = function(g) kit.op(g, { op = "draw", n = 1, who = "opponent" }) end }
end)

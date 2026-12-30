-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(5914184, "Double Payback", function(c)
  c:trigger{ description = "Destroy this card", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = "phase_start", who = "opponent" }) and kit.check_cond(g, { t = "phase", phase = "end", who = "opponent" }) end, mandatory = true, event = "phase_start", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "self" } }) kit.op(g, { op = "damage", n = 2000, who = "opponent" }) end }
end)

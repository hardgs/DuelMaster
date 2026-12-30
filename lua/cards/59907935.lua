-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(59907935, "Cyber Archfiend", function(c)
  c:trigger{ range = { "monster" }, description = "destroy this card.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = "phase_start", who = "me" }) and kit.check_cond(g, { t = "phase", phase = "end", who = "me" }) end, mandatory = true, event = "phase_start", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "self" } }) end }
end)

-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(75223115, "Malefic Territory", function(c)
  c:trigger{ description = "negate the effects of face-up \"Malefic\" monsters on the field.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = "phase_start", who = "me" }) and kit.check_cond(g, { t = "phase", phase = "battle", who = "me" }) end, mandatory = true, event = "phase_start", operation = function(g) kit.op(g, { op = "negate", destroy = false }) end }
end)

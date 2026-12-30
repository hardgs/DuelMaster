-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(48386462, "The Cuckoo Commanded to Croon", function(c)
  c:ignition{ range = { "monster" }, description = "Destroy this card", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "self" } }) kit.op(g, { op = "draw", n = 1, who = "me" }) kit.op(g, { op = "discard", n = 1, who = "me" }) kit.op(g, { op = "draw", n = 1, who = "me" }) end }
  c:trigger{ range = { "monster" }, description = "draw 1 card.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = "phase_start", who = "me" }) and kit.check_cond(g, { t = "phase", phase = "end", who = "me" }) end, mandatory = true, event = "phase_start", operation = function(g) kit.op(g, { op = "draw", n = 1, who = "me" }) end }
end)

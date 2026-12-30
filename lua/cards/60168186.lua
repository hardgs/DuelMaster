-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(60168186, "Dark Contract with the Entities", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Gain 1000 LP.", operation = function(g) kit.op(g, { op = "heal", n = 1000, who = "me" }) kit.op(g, { op = "draw", n = 1, who = "me" }) kit.op(g, { op = "discard", n = 1, who = "me" }) end }
  c:trigger{ description = "Take 2000 damage.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = "phase_start", who = "me" }) and kit.check_cond(g, { t = "phase", phase = "standby", who = "me" }) end, mandatory = true, event = "phase_start", operation = function(g) kit.op(g, { op = "damage", n = 2000, who = "me" }) end }
end)

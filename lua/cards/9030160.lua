-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(9030160, "Dark Contract with the Eternal Darkness", function(c)
  c:trigger{ description = "Take 1000 damage.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = "phase_start", who = "me" }) and kit.check_cond(g, { t = "phase", phase = "standby", who = "me" }) end, mandatory = true, event = "phase_start", operation = function(g) kit.op(g, { op = "damage", n = 1000, who = "me" }) end }
end)

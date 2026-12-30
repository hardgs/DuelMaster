-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(27979109, "Gearbreed", function(c)
  c:trigger{ description = "draw 1 card.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = "phase_start", who = "me" }) and kit.check_cond(g, { t = "phase", phase = "draw", who = "me" }) and kit.check_cond(g, { t = "control", who = "me", filter = { where = "spelltrap", who = "both", kind = "spell" }, n = { min = 1, max = 1 } }) end, event = "phase_start", operation = function(g) kit.op(g, { op = "draw", n = 1, who = "me" }) end }
end)

-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(48712195, "Card Trader", function(c)
  c:trigger{ description = "draw 1 card.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = "phase_start", who = "me" }) and kit.check_cond(g, { t = "phase", phase = "standby", who = "me" }) end, event = "phase_start", operation = function(g) kit.op(g, { op = "draw", n = 1, who = "me" }) end }
end)

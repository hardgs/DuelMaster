-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(8324284, "Spirit Shield", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "negate that attack.", operation = function(g) kit.op(g, { op = "negateAttack" }) end }
  c:trigger{ description = "Send this card to the GY.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = "phase_start", who = "me" }) and kit.check_cond(g, { t = "phase", phase = "end", who = "me" }) end, mandatory = true, event = "phase_start", operation = function(g) kit.op(g, { op = "toGrave", sel = { t = "self" } }) end }
end)

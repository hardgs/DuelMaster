-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(70222318, "Mount Sylvania", function(c)
  c:trigger{ description = "send it to the Graveyard.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = "phase_start", who = "opponent" }) and kit.check_cond(g, { t = "phase", phase = "end", who = "opponent" }) end, event = "phase_start", operation = function(g) kit.op(g, { op = "toGrave", sel = { t = "target" } }) end }
end)

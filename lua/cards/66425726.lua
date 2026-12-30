-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(66425726, "Odd-Eyes Pendulumgraph Dragon", function(c)
  c:trigger{ range = { "spell" }, description = "return this card to the hand.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = "phase_start", who = "me" }) and kit.check_cond(g, { t = "phase", phase = "end", who = "me" }) end, event = "phase_start", operation = function(g) kit.op(g, { op = "toHand", sel = { t = "self" } }) end }
end)

-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(44178886, "Ehren, Lightsworn Monk", function(c)
  c:trigger{ range = { "monster" }, description = "Shuffle that monster into the Deck.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = "attack_declared" }) end, mandatory = true, event = "attack_declared", operation = function(g) kit.op(g, { op = "toDeck", sel = { t = "target" }, pos = "shuffle" }) end }
  c:trigger{ range = { "monster" }, description = "Send the top 3 cards of your Deck to the Graveyard.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = "phase_start", who = "me" }) and kit.check_cond(g, { t = "phase", phase = "end", who = "me" }) end, mandatory = true, event = "phase_start", operation = function(g) kit.op(g, { op = "mill", n = 3, who = "me" }) end }
end)

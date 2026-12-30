-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(96235275, "Jain, Lightsworn Paladin", function(c)
  c:trigger{ range = { "monster" }, description = "Send the top 2 cards of your Deck to the Graveyard.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = "phase_start", who = "me" }) and kit.check_cond(g, { t = "phase", phase = "end", who = "me" }) end, mandatory = true, event = "phase_start", operation = function(g) kit.op(g, { op = "mill", n = 2, who = "me" }) end }
end)

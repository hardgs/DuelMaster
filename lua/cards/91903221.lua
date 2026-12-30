-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(91903221, "Evoltile Elginero", function(c)
  c:trigger{ range = { "grave" }, description = "Draw 1 card, then", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "sent_to_grave" }, reason = "tribute" }) end, mandatory = true, event = "sent_to_grave", operation = function(g) kit.op(g, { op = "draw", n = 1, who = "me" }) end }
end)

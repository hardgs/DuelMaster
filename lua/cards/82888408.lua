-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(82888408, "The Fabled Cerburrel", function(c)
  c:trigger{ range = { "grave" }, description = "Special Summon it.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "sent_to_grave" }, reason = "discard" }) end, mandatory = true, event = "sent_to_grave", operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "attack" }) end }
end)

-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(47741109, "Sylvan Snapdrassinagon", function(c)
  c:trigger{ range = { "grave" }, description = "send it to the Graveyard.", condition = function(g) return kit.self_ok(g, "equipped") and kit.check_cond(g, { t = "event", event = "sent_to_grave" }) end, event = "sent_to_grave", operation = function(g) kit.op(g, { op = "toGrave", sel = { t = "target" } }) end }
  c:trigger{ range = { "grave" }, description = "send it to the Graveyard.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "sent_to_grave" }, reason = "effect" }) end, event = "sent_to_grave", operation = function(g) kit.op(g, { op = "toGrave", sel = { t = "target" } }) end }
end)

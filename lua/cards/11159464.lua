-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(11159464, "Worm Hope", function(c)
  c:trigger{ range = { "monster" }, description = "draw 1 card.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "flipped", "flip_summoned" } }) end, mandatory = true, event = { "flipped", "flip_summoned" }, operation = function(g) kit.op(g, { op = "draw", n = 1, who = "me" }) end }
  c:trigger{ range = { "grave" }, description = "send 1 card from your hand to the Graveyard.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "sent_to_grave" } }) end, mandatory = true, event = "sent_to_grave", operation = function(g) kit.op(g, { op = "discard", n = 1, who = "me" }) end }
end)

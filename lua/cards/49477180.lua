-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(49477180, "Vendread Striges", function(c)
  c:trigger{ range = { "grave" }, description = "Special Summon this card, but banish it when it leaves the field.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "sent_to_grave" } }) end, event = "sent_to_grave", operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
  c:ignition{ range = { "monster" }, description = "You can draw 1 card", operation = function(g) kit.op(g, { op = "draw", n = 1, who = "me" }) kit.op(g, { op = "discard", n = 1, who = "me" }) end }
end)

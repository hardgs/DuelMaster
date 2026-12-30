-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(25407406, "Gladiator Beast's Battle Gladius", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "It gains 300 ATK.", operation = function(g) kit.op(g, { op = "stat", sel = { t = "target" }, atk = 300, def = 0, dur = "permanent" }) end }
  c:trigger{ range = { "spell" }, description = "return this card to your hand.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "sent_to_grave" } }) end, mandatory = true, event = "sent_to_grave", operation = function(g) kit.op(g, { op = "toHand", sel = { t = "self" } }) end }
end)

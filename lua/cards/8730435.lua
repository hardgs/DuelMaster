-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(8730435, "Gladiator Beast's Battle Archfiend Shield", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "destroy this card instead.", condition = function(g) return kit.check_cond(g, { t = "event", event = "destroyed" }) end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "self" } }) end }
  c:trigger{ range = { "spell" }, description = "Return this card to your hand.", condition = function(g) return kit.self_ok(g, "equipped") and kit.check_cond(g, { t = "event", event = "sent_to_grave" }) end, mandatory = true, event = "sent_to_grave", operation = function(g) kit.op(g, { op = "toHand", sel = { t = "self" } }) end }
end)

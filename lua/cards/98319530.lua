-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(98319530, "\"Infernoble Arms - Almace\"", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "destroy this card.", condition = function(g) return kit.check_cond(g, { t = "equipped" }) end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "self" } }) end }
  c:trigger{ range = { "spell" }, description = "add it to your hand.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "sent_to_grave" } }) end, event = "sent_to_grave", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { where = "grave", who = "me", kind = "monster", race = "Warrior", attribute = "FIRE" } }) end, operation = function(g) kit.op(g, { op = "toHand", sel = { t = "target" } }) end }
end)

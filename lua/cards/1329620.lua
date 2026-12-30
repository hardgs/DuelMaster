-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(1329620, "Tearlaments Cryme", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Negate the activation", operation = function(g) kit.op(g, { op = "negate", destroy = false }) kit.op(g, { op = "toDeck", sel = { t = "target" }, pos = "shuffle" }) end }
  c:trigger{ range = { "spell" }, description = "add it to your hand.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "sent_to_grave" }, reason = "effect" }) end, event = "sent_to_grave", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "banished", who = "me", filter = { where = "banished", who = "me", kind = "monster", names = { "tearlaments" } } }) end, operation = function(g) kit.op(g, { op = "toHand", sel = { t = "target" } }) end }
end)

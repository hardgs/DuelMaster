-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(54207171, "Mementotlan Akihiron", function(c)
  c:trigger{ range = { "grave" }, description = "add it to your hand.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "destroyed" }, reason = "effect" }) end, event = "destroyed", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { where = "grave", who = "me", kind = "monster", names = { "memento" } } }) end, operation = function(g) kit.op(g, { op = "toHand", sel = { t = "target" } }) end }
  c:ignition{ range = { "hand" }, description = "You can Special Summon this card.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)

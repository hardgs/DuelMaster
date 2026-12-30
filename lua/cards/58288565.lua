-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(58288565, "Butterfly Fish", function(c)
  c:ignition{ range = { "monster" }, description = "You can add this card to your hand.", operation = function(g) kit.op(g, { op = "toHand", sel = { t = "self" } }) end }
  c:trigger{ range = { "grave" }, description = "You can discard 1 card to the GY;", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.self_ok(g, "equipped") and kit.check_cond(g, { t = "event", event = "sent_to_grave" }) end, event = "sent_to_grave", cost = function(g) if kit.pay(g, { op = "discard", n = 1 }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)

-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(33760966, "Dracotail Arthalion", function(c)
  c:trigger{ range = { "monster" }, description = "return them to the hand.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "special_summoned" } }) end, event = "special_summoned", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "hand", who = "both", filter = { where = "hand", who = "both", kind = "monster" } }) end, operation = function(g) kit.op(g, { op = "toHand", sel = { t = "target" } }) end }
  c:ignition{ range = { "hand" }, description = "You can Special Summon this card, but banish it when it leaves the field.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)

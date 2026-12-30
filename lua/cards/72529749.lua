-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(72529749, "Topologic Trisbaena", function(c)
  c:trigger{ range = { "monster" }, description = "and if you do, inflict 500 damage to your opponent for each of their cards banished by this effect.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "special_summoned" } }) end, mandatory = true, event = "special_summoned", operation = function(g) kit.op(g, { op = "damage", n = 500, who = "opponent" }) end }
end)

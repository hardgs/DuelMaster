-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(46412900, "Volcanic Emperor", function(c)
  c:ignition{ range = { "monster" }, description = "You can inflict 500 damage to your opponent for each banished Pyro monster", operation = function(g) kit.op(g, { op = "damage", n = 500, who = "opponent" }) end }
  c:trigger{ range = { "monster" }, description = "inflict 500 damage to your opponent.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = "special_summoned", who = "opponent" }) end, mandatory = true, event = "special_summoned", operation = function(g) kit.op(g, { op = "damage", n = 500, who = "opponent" }) end }
end)

-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(45716579, "Earthbound Servant Geo Kraken", function(c)
  c:trigger{ range = { "monster" }, description = "and if you do, inflict 800 damage to your opponent for each monster destroyed.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "special_summoned" } }) end, event = "special_summoned", operation = function(g) kit.op(g, { op = "damage", n = 800, who = "opponent" }) end }
end)

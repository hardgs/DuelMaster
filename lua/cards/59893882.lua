-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(59893882, "Evil HERO Inferno Wing - Backfire", function(c)
  c:trigger{ range = { "monster" }, description = "Inflict 2100 damage to your opponent.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "special_summoned" } }) end, event = "special_summoned", operation = function(g) kit.op(g, { op = "damage", n = 2100, who = "opponent" }) end }
end)

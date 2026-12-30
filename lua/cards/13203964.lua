-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(13203964, "Perfectron Hydradrive Dragon", function(c)
  c:trigger{ range = { "monster" }, description = "inflict 300 damage to your opponent for each Link Monster in your GY.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "special_summoned" } }) end, mandatory = true, event = "special_summoned", operation = function(g) kit.op(g, { op = "damage", n = 300, who = "opponent" }) end }
end)

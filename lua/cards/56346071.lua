-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(56346071, "Totem Five", function(c)
  c:trigger{ range = { "monster" }, description = "and if you do, inflict 500 damage to your opponent for each card destroyed.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "special_summoned" } }) end, mandatory = true, event = "special_summoned", operation = function(g) kit.op(g, { op = "damage", n = 500, who = "opponent" }) end }
end)

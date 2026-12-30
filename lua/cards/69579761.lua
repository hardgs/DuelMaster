-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(69579761, "Des Koala", function(c)
  c:trigger{ range = { "monster" }, description = "Inflict 400 damage to your opponent for each card in their hand.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "flipped", "flip_summoned" } }) end, event = { "flipped", "flip_summoned" }, operation = function(g) kit.op(g, { op = "damage", n = 400, who = "opponent" }) end }
end)

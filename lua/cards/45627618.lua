-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(45627618, "Odd-Eyes Rebellion Dragon", function(c)
  c:trigger{ range = { "monster" }, description = "and if you do, inflict 1000 damage to your opponent for each card destroyed, also this card can make 3 attacks during each Battle Phase this turn.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "special_summoned" } }) end, mandatory = true, event = "special_summoned", operation = function(g) kit.op(g, { op = "damage", n = 1000, who = "opponent" }) end }
  c:trigger{ range = { "grave" }, description = "and if you do, place this card in your Pendulum Zone.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "battle_destroyed" } }) end, event = "battle_destroyed", operation = function(g) kit.op(g, { op = "pendulumSet", sel = { t = "self" } }) end }
end)

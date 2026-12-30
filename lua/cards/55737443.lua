-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(55737443, "Exxod, Master of The Guard", function(c)
  c:trigger{ range = { "monster" }, description = "inflict 1000 damage to your opponent.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "flipped", "flip_summoned" } }) end, mandatory = true, event = { "flipped", "flip_summoned" }, operation = function(g) kit.op(g, { op = "damage", n = 1000, who = "opponent" }) end }
end)

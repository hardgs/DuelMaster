-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(49144107, "Creepy Coney", function(c)
  c:trigger{ range = { "monster" }, description = "Inflict 1000 damage to your opponent for each face-up Normal Monster you control, except Tokens.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "flipped", "flip_summoned" } }) end, event = { "flipped", "flip_summoned" }, operation = function(g) kit.op(g, { op = "damage", n = 1000, who = "opponent" }) end }
end)

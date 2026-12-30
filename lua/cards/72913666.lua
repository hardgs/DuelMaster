-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(72913666, "Ghostrick Warwolf", function(c)
  c:ignition{ range = { "monster" }, description = "You can change this card to face-down Defense Position.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "changePos", sel = { t = "self" }, pos = "facedown" }) end }
  c:trigger{ range = { "monster" }, description = "Inflict 100 damage to your opponent for each Set card on the field.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "flipped", "flip_summoned" } }) end, mandatory = true, event = { "flipped", "flip_summoned" }, operation = function(g) kit.op(g, { op = "damage", n = 100, who = "opponent" }) end }
end)

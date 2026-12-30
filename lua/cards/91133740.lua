-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(91133740, "Snowman Eater", function(c)
  c:trigger{ range = { "monster" }, description = "destroy that target.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "flipped", "flip_summoned" } }) end, event = { "flipped", "flip_summoned" }, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "both", filter = { where = "field", who = "both", kind = "monster", faceUp = true } }) end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)

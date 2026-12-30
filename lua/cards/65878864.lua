-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(65878864, "Nobleman-Eater Bug", function(c)
  c:trigger{ range = { "monster" }, description = "Destroy 2 monsters on the field.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "flipped", "flip_summoned" } }) end, event = { "flipped", "flip_summoned" }, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { where = "field", who = "both", kind = "monster" }, n = { min = 2, max = 2 } } }) end }
end)

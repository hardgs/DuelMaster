-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(94388754, "Flower Cardian Clover with Boar", function(c)
  c:trigger{ range = { "monster" }, description = "Draw 1 card, and if you do, show it, then, if it is a \"Flower Cardian\" monster", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "special_summoned" } }) end, mandatory = true, event = "special_summoned", operation = function(g) kit.op(g, { op = "draw", n = 1, who = "me" }) end }
  c:ignition{ range = { "monster" }, description = "you can destroy 1 monster your opponent controls.", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { where = "field", who = "opponent", kind = "monster" }, n = { min = 1, max = 1 } } }) kit.op(g, { op = "toGrave", sel = { t = "target" } }) end }
end)

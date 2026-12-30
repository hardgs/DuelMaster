-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(33236860, "Blackwing - Silverwind the Ascendant", function(c)
  c:trigger{ range = { "monster" }, description = "destroy those targets.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "special_summoned" } }) end, event = "special_summoned", target = function(g) return kit.target(g, { t = "target", n = { min = 0, max = 2 }, where = "field", who = "both", filter = { where = "field", who = "both", kind = "monster", faceUp = true } }) end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)

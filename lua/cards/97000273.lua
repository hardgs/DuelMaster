-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(97000273, "Scrap Kong", function(c)
  c:trigger{ range = { "monster" }, description = "destroy it.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "normal_summoned" } }) end, mandatory = true, event = "normal_summoned", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)

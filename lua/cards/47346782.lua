-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(47346782, "Centerfrog", function(c)
  c:trigger{ range = { "monster" }, description = "Change it to Defense Position.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "normal_summoned", "special_summoned" } }) end, mandatory = true, event = { "normal_summoned", "special_summoned" }, operation = function(g) kit.op(g, { op = "changePos", sel = { t = "target" }, pos = "defense" }) end }
end)

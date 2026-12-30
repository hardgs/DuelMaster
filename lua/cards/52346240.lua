-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(52346240, "Lock Cat", function(c)
  c:trigger{ range = { "monster" }, description = "Its effects are negated.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "normal_summoned" } }) end, event = "normal_summoned", operation = function(g) kit.op(g, { op = "addProp", sel = { t = "target" }, prop = "negated_effects", dur = "permanent" }) end }
end)

-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(58683667, "Lethargisaurus", function(c)
  c:trigger{ range = { "monster" }, description = "Change it to Defense Position.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "special_summoned" } }) end, mandatory = true, event = "special_summoned", operation = function(g) kit.op(g, { op = "changePos", sel = { t = "target" }, pos = "defense" }) kit.op(g, { op = "changePos", sel = { t = "cards", who = "both", where = "monster", filter = { where = "field", who = "both", kind = "monster", faceUp = true, pos = "defense" }, n = { min = 1, max = 99, all = true } }, pos = "defense" }) end }
end)

-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(69170403, "Astra Ghouls", function(c)
  c:trigger{ range = { "monster" }, description = "Special Summon it in Defense Position, but its effects are negated", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "normal_summoned" } }) end, event = "normal_summoned", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { where = "grave", who = "me", kind = "monster", levelMax = 4 } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "defense" }) kit.op(g, { op = "banish", sel = { t = "target" }, faceDown = false }) end }
end)

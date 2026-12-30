-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(7903368, "Crystal Skull", function(c)
  c:trigger{ range = { "monster" }, description = "Take 1000 damage", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "summoned" } }) end, mandatory = true, event = "summoned", operation = function(g) kit.op(g, { op = "damage", n = 1000, who = "me" }) kit.op(g, { op = "changePos", sel = { t = "self" }, pos = "defense" }) end }
end)

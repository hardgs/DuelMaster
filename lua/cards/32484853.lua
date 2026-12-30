-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(32484853, "Singularity Fiend", function(c)
  c:trigger{ range = { "monster" }, description = "destroy that monster(s).", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = "special_summoned", who = "opponent" }) end, event = "special_summoned", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)

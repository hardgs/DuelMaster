-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(51011872, "Trickstar Crimson Heart", function(c)
  c:trigger{ range = { "monster" }, description = "gain 200 LP.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "normal_summoned", "special_summoned" } }) end, mandatory = true, event = { "normal_summoned", "special_summoned" }, operation = function(g) kit.op(g, { op = "heal", n = 200, who = "me" }) kit.op(g, { op = "draw", n = 1, who = "both" }) end }
end)

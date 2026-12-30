-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(17132130, "Destiny HERO - Dogma", function(c)
  c:trigger{ range = { "monster" }, description = "Halve your opponent's LP.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "special_summoned" } }) end, mandatory = true, event = "special_summoned", operation = function(g) kit.op(g, { op = "halveLp", who = "opponent" }) end }
end)

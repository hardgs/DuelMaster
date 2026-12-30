-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(58680635, "Electrode Beast Anion", function(c)
  c:trigger{ range = { "monster" }, description = "and if you do, draw 1 card.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "normal_summoned" } }) end, event = "normal_summoned", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "me", filter = { where = "field", who = "me", kind = "any" } }) end, operation = function(g) kit.op(g, { op = "draw", n = 1, who = "me" }) end }
end)

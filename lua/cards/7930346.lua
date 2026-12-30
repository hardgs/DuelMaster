-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(7930346, "Origami Goddess", function(c)
  c:ignition{ range = { "monster" }, description = "and if you do, draw 1 card for every 2 heads.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "phase", phase = "main1", who = "me" }) and kit.check_cond(g, { t = "phase", phase = "main1", who = "me" }) end, operation = function(g) kit.op(g, { op = "draw", n = 1, who = "me" }) end }
end)

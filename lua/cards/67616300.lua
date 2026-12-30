-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(67616300, "Chicken Game", function(c)
  c:ignition{ range = { "monster" }, description = "Draw 1 card.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "phase", phase = "main1", who = "me" }) and kit.check_cond(g, { t = "phase", phase = "main1", who = "me" }) end, operation = function(g) kit.op(g, { op = "draw", n = 1, who = "me" }) kit.op(g, { op = "destroy", sel = { t = "self" } }) end }
end)

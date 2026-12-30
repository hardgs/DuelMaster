-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(22593417, "Topologic Gumblar Dragon", function(c)
  c:ignition{ range = { "monster" }, description = "inflict 3000 damage to them.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "phase", phase = "main1", who = "me" }) and kit.check_cond(g, { t = "phase", phase = "main1", who = "me" }) end, operation = function(g) kit.op(g, { op = "damage", n = 3000, who = "opponent" }) end }
end)

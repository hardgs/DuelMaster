-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(84054556, "DoomZ Command \"A.D.R.A.S.T.E.I.A.\"", function(c)
  c:ignition{ range = { "monster" }, description = "You can destroy the equipped monster, and if you do, Special Summon 1 \"DoomZ\" monster in Defense Position, except the destroyed monster, from your hand, GY, or banishment.", limit = { count = 1, per = "turn", scope = "name", group = "shared" }, condition = function(g) return kit.check_cond(g, { t = "phase", phase = "main1", who = "me" }) and kit.check_cond(g, { t = "phase", phase = "main1", who = "me" }) end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "equipped" } }) end }
end)

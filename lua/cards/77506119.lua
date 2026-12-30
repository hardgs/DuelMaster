-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(77506119, "Thunder Unicorn", function(c)
  c:ignition{ range = { "monster" }, description = "It loses 500 ATK for each monster you control, until the End Phase.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "phase", phase = "main1", who = "me" }) and kit.check_cond(g, { t = "phase", phase = "main1", who = "me" }) end, operation = function(g) kit.op(g, { op = "stat", sel = { t = "target" }, atk = -500, def = 0, dur = "end_turn" }) end }
end)

-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(96789758, "Aromage Jasmine", function(c)
  c:ignition{ range = { "monster" }, description = "Draw 1 card.", condition = function(g) return kit.check_cond(g, { t = "phase", phase = "main1", who = "opponent" }) and kit.check_cond(g, { t = "phase", phase = "main1", who = "opponent" }) end, operation = function(g) kit.op(g, { op = "draw", n = 1, who = "me" }) end }
end)

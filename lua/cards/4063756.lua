-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(4063756, "Mediclius the Extraordinary Power Patron", function(c)
  c:ignition{ range = { "monster" }, description = "You can negate the effects of all face-up monsters your opponent currently controls, also until the end of this turn, their ATK become halved.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "phase", phase = "main1", who = "me" }) and kit.check_cond(g, { t = "phase", phase = "main1", who = "me" }) end, operation = function(g) kit.op(g, { op = "negate", destroy = false }) end }
end)

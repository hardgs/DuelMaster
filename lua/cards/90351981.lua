-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(90351981, "Orcustrated Babel", function(c)
  c:ignition{ range = { "monster" }, description = "You can send 1 card from your hand to the GY;", condition = function(g) return kit.check_cond(g, { t = "phase", phase = "main1", who = "me" }) and kit.check_cond(g, { t = "phase", phase = "main1", who = "me" }) end, operation = function(g) kit.op(g, { op = "discard", n = 1, who = "me" }) kit.op(g, { op = "toHand", sel = { t = "self" } }) end }
end)

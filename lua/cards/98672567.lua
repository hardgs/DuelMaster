-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(98672567, "Pot of Dichotomy", function(c)
  c:ignition{ range = { "monster" }, description = "draw 2 cards.", condition = function(g) return kit.check_cond(g, { t = "phase", phase = "main1", who = "me" }) and kit.check_cond(g, { t = "phase", phase = "main1", who = "me" }) end, target = function(g) return kit.target(g, { t = "target", n = { min = 3, max = 3 }, where = "grave", who = "me", filter = { where = "grave", who = "me", kind = "monster" } }) end, operation = function(g) kit.op(g, { op = "draw", n = 2, who = "me" }) end }
end)

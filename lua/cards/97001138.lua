-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(97001138, "Dark Advance", function(c)
  c:ignition{ range = { "monster" }, description = "add it to your hand, then immediately after this effect resolves", condition = function(g) return kit.check_cond(g, { t = "phase", phase = "main1", who = "both" }) and kit.check_cond(g, { t = "phase", phase = "main1", who = "both" }) end, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { where = "grave", who = "me", kind = "monster", atkMin = 2400 } }) end, operation = function(g) kit.op(g, { op = "toHand", sel = { t = "target" } }) end }
end)

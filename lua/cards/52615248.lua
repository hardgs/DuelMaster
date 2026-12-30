-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(52615248, "Progleo", function(c)
  c:ignition{ range = { "monster" }, description = "Special Summon it, but banish it when it leaves the field.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "phase", phase = "main1", who = "me" }) and kit.check_cond(g, { t = "phase", phase = "main1", who = "me" }) end, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "both", filter = { where = "grave", who = "both", kind = "monster", isLink = true } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "attack" }) end }
end)

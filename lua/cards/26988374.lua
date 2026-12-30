-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(26988374, "Magikey Deity - Ashtartu", function(c)
  c:quick{ range = { "monster" }, description = "and if you do, banish that monster.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "phase", phase = "main1", who = "opponent" }) and kit.check_cond(g, { t = "phase", phase = "main1", who = "opponent" }) end, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { where = "grave", who = "me", kind = "monster", names = { "magikey" }, isNormal = true } }) end, operation = function(g) kit.op(g, { op = "banish", sel = { t = "target" } }) end }
end)

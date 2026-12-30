-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(27946124, "Sunvine Shrine", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 Level 4 or lower Plant Normal Monster from your GY.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "phase", phase = "main1", who = "me" }) and kit.check_cond(g, { t = "phase", phase = "main1", who = "me" }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { where = "grave", who = "me", kind = "monster", race = "Plant", levelMax = 4, isNormal = true }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)

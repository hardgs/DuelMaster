-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(48452496, "Snake-Eyes Flamberge Dragon", function(c)
  c:quick{ range = { "monster" }, description = "Special Summon it to your field.", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "spelltrap", who = "both", filter = { where = "spelltrap", who = "both", kind = "spell" } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "attack" }) end }
  c:ignition{ range = { "monster" }, description = "You can Special Summon 2 Level 1 FIRE monsters from your GY.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { where = "grave", who = "me", kind = "monster", attribute = "FIRE", level = 1 }, n = { min = 2, max = 2 } }, pos = "attack" }) end }
end)

-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(17947697, "Maiden of White", function(c)
  c:ignition{ range = { "hand" }, description = "You can Special Summon this card.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
  c:quick{ range = { "monster" }, speed = 2, description = "You can Special Summon 1 \"Blue-Eyes White Dragon\" or 1 Level 1 LIGHT Tuner from your GY.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "chain" }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { where = "grave", who = "me", kind = "monster", attribute = "LIGHT", names = { "blue-eyes white dragon" }, level = 1, typeInc = "Tuner" }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)

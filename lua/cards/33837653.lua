-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(33837653, "Tenma the Sky Star", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 Level 5 EARTH Warrior monster from your hand.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", race = "Warrior", attribute = "EARTH", level = 5 }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
  c:quick{ range = { "monster" }, speed = 2, description = "and if you do, negate the activation, and if you do that, destroy that card.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "chain", who = "opponent", kind = "monster" }) end, operation = function(g) kit.op(g, { op = "negate", destroy = false }) end }
end)

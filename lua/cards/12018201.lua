-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(12018201, "Lavalval Exlord", function(c)
  c:quick{ range = { "monster" }, speed = 2, description = "You can destroy that monster", condition = function(g) return kit.check_cond(g, { t = "chain", who = "opponent", kind = "monster" }) end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) kit.op(g, { op = "damage", n = 1000, who = "opponent" }) end }
  c:ignition{ range = { "monster" }, description = "You can Special Summon up to 3 non-Synchro FIRE monsters with 200 DEF from your GY in Defense Position, but negate their effects.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { where = "grave", who = "me", kind = "monster", pos = "defense", attribute = "FIRE" }, n = { min = 0, max = 3 } }, pos = "attack" }) end }
end)

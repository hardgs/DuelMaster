-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(24799107, "Dragonmaid Sheou", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 Level 9 or lower \"Dragonmaid\" monster from your hand or GY.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", names = { "dragonmaid" }, levelMax = 9 }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
  c:quick{ range = { "monster" }, speed = 2, description = "You can negate the activation", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "chain", who = "opponent" }) end, operation = function(g) kit.op(g, { op = "negate", destroy = false }) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)

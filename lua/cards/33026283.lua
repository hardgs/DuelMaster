-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(33026283, "Dual Avatar - Empowered Kon-Gyo", function(c)
  c:ignition{ range = { "monster" }, description = "You can return 1 monster your opponent controls to the hand.", operation = function(g) kit.op(g, { op = "toHand", sel = { t = "cards", who = "opponent", where = "monster", filter = { where = "field", who = "opponent", kind = "monster" }, n = { min = 1, max = 1 } } }) end }
  c:quick{ range = { "monster" }, speed = 2, description = "You can negate the activation.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "chain", who = "opponent", kind = "spell" }) end, operation = function(g) kit.op(g, { op = "negate", destroy = false }) end }
end)

-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(18847598, "Advanced Crystal Beast Amber Mammoth", function(c)
  c:quick{ range = { "monster" }, speed = 2, description = "You can negate the activation.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "chain", who = "opponent" }) end, operation = function(g) kit.op(g, { op = "negate", destroy = false }) end }
  c:ignition{ range = { "monster" }, description = "You can negate that attack.", operation = function(g) kit.op(g, { op = "negateAttack" }) end }
end)

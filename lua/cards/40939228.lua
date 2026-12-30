-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(40939228, "Shooting Majestic Star Dragon", function(c)
  c:ignition{ range = { "monster" }, description = "You can negate the effects of 1 Effect Monster your opponent controls.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "negate", destroy = false }) end }
  c:quick{ range = { "monster" }, speed = 2, description = "and if you do, negate the activation, and if you do that, banish that card.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "chain", who = "opponent" }) end, operation = function(g) kit.op(g, { op = "negate", destroy = false }) end }
end)

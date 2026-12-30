-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(39321065, "Silent Swordsman Zero", function(c)
  c:quick{ range = { "monster" }, speed = 2, description = "You can negate the activation, and if you do, increase this card's Level by 1.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "chain", who = "opponent", kind = "monster" }) end, operation = function(g) kit.op(g, { op = "negate", destroy = false }) end }
end)

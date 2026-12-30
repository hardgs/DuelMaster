-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(46033517, "Machina Ruinforce", function(c)
  c:quick{ range = { "monster" }, speed = 2, description = "You can pay half your LP;", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "chain", who = "opponent" }) end, cost = function(g) if kit.pay(g, { op = "payLpHalf" }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "halveLp", who = "opponent" }) end }
end)

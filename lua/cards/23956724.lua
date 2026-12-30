-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(23956724, "Karin the Celestial Sage of the Highest Heights", function(c)
  c:quick{ range = { "monster" }, speed = 2, description = "You can detach 1 material from this card;", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "chain", who = "opponent", kind = "monster" }) end, cost = function(g) if kit.pay(g, { op = "detach", n = 1 }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "draw", n = 1, who = "opponent" }) end }
end)

-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(19959563, "Punishment Dragon", function(c)
  c:quick{ range = { "monster" }, description = "You can pay 1000 LP;", limit = { count = 1, per = "turn", scope = "name" }, cost = function(g) if kit.pay(g, { op = "payLp", n = 1000 }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "mill", n = 4, who = "me" }) end }
end)

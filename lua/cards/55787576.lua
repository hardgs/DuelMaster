-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(55787576, "World Legacy - \"World Shield\"", function(c)
  c:ignition{ range = { "monster" }, description = "You can pay 1000 LP;", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "phase", phase = "standby", who = "me" }) and kit.check_cond(g, { t = "phase", phase = "standby", who = "me" }) end, cost = function(g) if kit.pay(g, { op = "payLp", n = 1000 }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)

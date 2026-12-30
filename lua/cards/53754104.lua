-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(53754104, "Guard Mantis", function(c)
  c:ignition{ range = { "monster" }, description = "You can pay 1000 LP;", cost = function(g) if kit.pay(g, { op = "payLp", n = 1000 }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "defense" }) end }
  c:quick{ range = { "monster" }, description = "change its battle position.", limit = { count = 1, per = "turn", scope = "name" }, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "me", filter = { where = "field", who = "me", kind = "monster", race = "Insect" } }) end, operation = function(g) kit.op(g, { op = "changePos", sel = { t = "target" }, pos = "toggle" }) end }
end)

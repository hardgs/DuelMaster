-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(56984514, "Golden Land Forever!", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Tribute 1 Zombie monster;", limit = { count = 1, per = "turn", scope = "name" }, cost = function(g) if kit.pay(g, { op = "tribute", n = 1, filter = { where = "field", who = "both", kind = "monster", race = "Zombie" } }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "negate", destroy = false }) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)

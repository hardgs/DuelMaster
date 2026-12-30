-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(41424250, "Chaos End Ruler - Master of the Beginning and End", function(c)
  c:ignition{ range = { "monster" }, description = "You can pay 1000 LP;", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "control", who = "me", filter = { where = "field", who = "both", kind = "any" }, n = { min = 1, max = 1 } }) end, cost = function(g) if kit.pay(g, { op = "payLp", n = 1000 }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "damage", n = 500, who = "opponent" }) end }
end)

-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(44487250, "Xyz Block", function(c)
  c:activate{ range = { "set" }, speed = 3, description = "Detach 1 Xyz Material from a monster you control;", condition = function(g) return kit.check_cond(g, { t = "chain", who = "opponent", kind = "monster" }) end, cost = function(g) if kit.pay(g, { op = "detach", n = 1 }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "negate", destroy = false }) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)

-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(1527418, "Wiz, Sage Fur Hire", function(c)
  c:ignition{ range = { "monster" }, description = "You can gain 500 LP for each monster \"Fur Hire\" you control with a different name, except \"Wiz, Sage Fur Hire\".", operation = function(g) kit.op(g, { op = "heal", n = 500, who = "me" }) end }
  c:quick{ range = { "monster" }, speed = 2, description = "You can discard 1 card \"Fur Hire\";", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "chain", who = "opponent", kind = "spell" }) end, cost = function(g) if kit.pay(g, { op = "discard", n = 1 }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "negate", destroy = false }) end }
end)

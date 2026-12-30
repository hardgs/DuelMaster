-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(2061963, "Number 104: Masquerade", function(c)
  c:ignition{ range = { "monster" }, description = "You can detach 1 Xyz Material from this card;", condition = function(g) return kit.check_cond(g, { t = "phase", phase = "battle", who = "opponent" }) and kit.check_cond(g, { t = "phase", phase = "battle", who = "opponent" }) end, cost = function(g) if kit.pay(g, { op = "detach", n = 1 }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "negate", destroy = false }) kit.op(g, { op = "damage", n = 800, who = "opponent" }) end }
end)

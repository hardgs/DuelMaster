-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(3790062, "Number 65: Djinn Buster", function(c)
  c:quick{ range = { "monster" }, description = "You can detach 2 Xyz Materials from this card;", cost = function(g) if kit.pay(g, { op = "detach", n = 2 }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "negate", destroy = false }) kit.op(g, { op = "damage", n = 500, who = "opponent" }) end }
end)

-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(38491199, "Junkuriboh", function(c)
  c:quick{ range = { "monster" }, speed = 2, description = "You can send this card from your hand or field to the GY;", condition = function(g) return kit.check_cond(g, { t = "chain", who = "opponent" }) end, cost = function(g) if kit.pay(g, { op = "sendSelfGrave" }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "negate", destroy = false }) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)

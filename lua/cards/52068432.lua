-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(52068432, "Nekroz of Trishula", function(c)
  c:quick{ range = { "monster" }, speed = 2, description = "You can discard this card;", condition = function(g) return kit.check_cond(g, { t = "chain", kind = "monster" }) end, cost = function(g) if kit.pay(g, { op = "discardSelf" }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "negate", destroy = false }) end }
end)

-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(98502113, "Dark Paladin", function(c)
  c:quick{ range = { "monster" }, speed = 2, description = "You can discard 1 card;", condition = function(g) return kit.check_cond(g, { t = "chain", kind = "spell" }) end, cost = function(g) if kit.pay(g, { op = "discard", n = 1 }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "negate", destroy = false }) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)

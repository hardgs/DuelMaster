-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(94919024, "Lunalight Crimson Fox", function(c)
  c:quick{ range = { "monster" }, speed = 2, description = "You can banish this card from your GY;", condition = function(g) return kit.check_cond(g, { t = "chain", kind = "monster" }) end, cost = function(g) if kit.pay(g, { op = "banishSelf", from = "grave" }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "negate", destroy = false }) end }
end)

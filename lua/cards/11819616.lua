-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(11819616, "Tytannial, Princess of Camellias", function(c)
  c:quick{ range = { "monster" }, speed = 2, description = "You can Tribute 1 face-up Plant monster;", condition = function(g) return kit.check_cond(g, { t = "chain" }) end, cost = function(g) if kit.pay(g, { op = "tribute", n = 1, filter = { where = "field", who = "both", kind = "monster", faceUp = true, race = "Plant" } }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "negate", destroy = false }) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)

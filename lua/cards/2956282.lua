-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(2956282, "Naturia Barkion", function(c)
  c:quick{ range = { "monster" }, description = "You can banish 2 cards from your Graveyard;", cost = function(g) if kit.pay(g, { op = "banishFrom", n = 2, from = "grave", filter = { where = "field", who = "both", kind = "any" } }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "negate", destroy = false }) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)

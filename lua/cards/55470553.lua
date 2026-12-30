-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(55470553, "Number 98: Antitopian", function(c)
  c:ignition{ range = { "monster" }, description = "You can detach 1 Xyz Material from this card;", cost = function(g) if kit.pay(g, { op = "detach", n = 1 }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "changePos", sel = { t = "target" }, pos = "defense" }) end }
  c:quick{ range = { "monster" }, description = "Special Summon this card in Defense Position, and if you do, attach that monster to this card as an Xyz Material.", limit = { count = 1, per = "turn", scope = "name" }, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "both", filter = { where = "field", who = "both", kind = "monster", names = { "utopia" } } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "defense" }) end }
end)

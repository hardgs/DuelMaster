-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(58600555, "Digital Bug Corebage", function(c)
  c:ignition{ range = { "monster" }, description = "You can detach 1 Xyz Material from this card", cost = function(g) if kit.pay(g, { op = "detach", n = 1 }) == false then return false end return true end, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "opponent", filter = { where = "field", who = "opponent", kind = "monster", pos = "defense" } }) end, operation = function(g) kit.op(g, { op = "toDeck", sel = { t = "target" }, pos = "shuffle" }) end }
end)

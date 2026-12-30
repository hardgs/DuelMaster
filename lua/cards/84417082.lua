-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(84417082, "Number 91: Thunder Spark Dragon", function(c)
  c:ignition{ range = { "monster" }, description = "Detach 3 Xyz Materials from this card;", limit = { count = 1, per = "turn", scope = "name" }, cost = function(g) if kit.pay(g, { op = "detach", n = 3 }) == false then return false end if kit.pay(g, { op = "detach", n = 5 }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "field", filter = { where = "field", who = "opponent", kind = "any" }, n = { min = 1, max = 99, all = true } } }) end }
end)

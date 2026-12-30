-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(43150717, "Xyz Lay", function(c)
  c:ignition{ range = { "monster" }, description = "Detach 2 materials from a monster(s) you control;", limit = { count = 1, per = "turn", scope = "name" }, cost = function(g) if kit.pay(g, { op = "detach", n = 2 }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", pos = "defense" }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)

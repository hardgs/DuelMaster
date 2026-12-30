-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(20349913, "Galactic Charity", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Discard 1 card;", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "control", who = "me", filter = { where = "field", who = "both", kind = "monster", names = { "galaxy" }, isXyz = true }, n = { min = 1, max = 1 } }) end, cost = function(g) if kit.pay(g, { op = "discard", n = 1 }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "draw", n = 2, who = "me" }) end }
end)

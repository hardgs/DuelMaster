-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(73341839, "Miniborrel Dragon", function(c)
  c:ignition{ range = { "monster" }, description = "You can Tribute 1 Link-3 or lower monster;", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "control", who = "me", filter = { where = "grave", who = "me", kind = "monster", names = { "borrel" }, isLink = true }, n = { min = 1, max = 1 } }) end, cost = function(g) if kit.pay(g, { op = "tribute", n = 1, filter = { where = "field", who = "both", kind = "monster" } }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)

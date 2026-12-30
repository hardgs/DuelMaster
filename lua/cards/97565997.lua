-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(97565997, "Ogdoabyss, the Ogdoadic Overlord", function(c)
  c:ignition{ range = { "grave" }, description = "You can Tribute 3 monsters;", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "selfLocation", where = "grave" }) end, cost = function(g) if kit.pay(g, { op = "tribute", n = 3, filter = { where = "field", who = "both", kind = "monster" } }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)

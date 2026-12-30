-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(90764875, "Gorgonic Ghoul", function(c)
  c:ignition{ range = { "monster" }, description = "You can pay 300 LP;", condition = function(g) return kit.check_cond(g, { t = "control", who = "me", filter = { where = "field", who = "both", kind = "any", names = { "gorgonic ghoul" } }, n = { min = 1, max = 1 } }) end, cost = function(g) if kit.pay(g, { op = "payLp", n = 300 }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)

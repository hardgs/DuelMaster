-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(79766336, "Trap of Darkness", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Pay 1000 LP", condition = function(g) return kit.check_cond(g, { t = "lp", who = "me", op = "<=", n = 3000 }) end, cost = function(g) if kit.pay(g, { op = "payLp", n = 1000 }) == false then return false end return true end, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { where = "grave", who = "me", kind = "monster", names = { "trap of darkness" }, exclude = "trap of darkness" } }) end, operation = function(g) kit.op(g, { op = "banish", sel = { t = "target" }, faceDown = false }) end }
end)

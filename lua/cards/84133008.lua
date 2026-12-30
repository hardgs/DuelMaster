-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(84133008, "Monster Eye", function(c)
  c:ignition{ range = { "monster" }, description = "You can pay 1000 Life Points;", cost = function(g) if kit.pay(g, { op = "payLp", n = 1000 }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "grave", filter = { where = "grave", who = "me", kind = "monster", names = { "polymerization" } }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)

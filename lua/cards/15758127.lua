-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(15758127, "Ursarctic Quint Charge", function(c)
  c:ignition{ range = { "monster" }, description = "You can pay 700 LP", limit = { count = 1, per = "turn", scope = "name" }, cost = function(g) if kit.pay(g, { op = "payLp", n = 700 }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "grave", filter = { where = "grave", who = "me", kind = "monster", names = { "ursarctic" } }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)

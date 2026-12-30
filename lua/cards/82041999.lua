-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(82041999, "Joruri-P.U.N.K. Madame Spider", function(c)
  c:ignition{ range = { "monster" }, description = "You can pay 600 LP;", limit = { count = 1, per = "turn", scope = "name" }, cost = function(g) if kit.pay(g, { op = "payLp", n = 600 }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "p.u.n.k." } }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)

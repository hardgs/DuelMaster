-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(50642380, "Gagaku-P.U.N.K. Wa Gon", function(c)
  c:ignition{ range = { "monster" }, description = "You can pay 600 LP;", cost = function(g) if kit.pay(g, { op = "payLp", n = 600 }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "p.u.n.k." } }, n = { min = 1, max = 1 } }, reveal = true }) end }
  c:quick{ range = { "monster" }, speed = 2, description = "You can draw 1 card.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "chain", who = "opponent", kind = "monster" }) end, operation = function(g) kit.op(g, { op = "draw", n = 1, who = "me" }) end }
end)

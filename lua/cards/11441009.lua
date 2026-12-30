-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(11441009, "P.U.N.K. JAM FEVER!", function(c)
  c:ignition{ range = { "monster" }, description = "You can pay 600 LP, then detach 1 material from this card;", limit = { count = 1, per = "turn", scope = "name" }, cost = function(g) if kit.pay(g, { op = "payLp", n = 600 }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "draw", n = 1, who = "me" }) end }
  c:ignition{ range = { "monster" }, description = "You can detach 1 material from this card;", limit = { count = 1, per = "turn", scope = "name" }, cost = function(g) if kit.pay(g, { op = "detach", n = 1 }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "negate", destroy = false }) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)

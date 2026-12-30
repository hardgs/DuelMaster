-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(8843569, "Wing Requital", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Pay 600 LP;", limit = { count = 1, per = "turn", scope = "name" }, cost = function(g) if kit.pay(g, { op = "payLp", n = 600 }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "draw", n = 2, who = "me" }) end }
end)

-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(69272449, "Maliss <P> White Rabbit", function(c)
  c:trigger{ range = { "banished" }, description = "You can pay 300 LP;", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "banished" } }) end, event = "banished", cost = function(g) if kit.pay(g, { op = "payLp", n = 300 }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "attack" }) end }
end)

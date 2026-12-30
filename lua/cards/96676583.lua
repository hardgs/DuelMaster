-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(96676583, "Maliss <P> Chessy Cat", function(c)
  c:ignition{ range = { "monster" }, description = "you can draw 2 cards.", limit = { count = 1, per = "turn", scope = "name", group = "shared" }, condition = function(g) return kit.check_cond(g, { t = "phase", phase = "main1", who = "me" }) and kit.check_cond(g, { t = "phase", phase = "main1", who = "me" }) end, operation = function(g) kit.op(g, { op = "draw", n = 2, who = "me" }) end }
  c:trigger{ range = { "banished" }, description = "You can pay 300 LP;", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "banished" } }) end, event = "banished", cost = function(g) if kit.pay(g, { op = "payLp", n = 300 }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "attack" }) end }
end)

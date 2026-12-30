-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(41442341, "Puppet Master", function(c)
  c:trigger{ range = { "monster" }, description = "You can pay 2000 LP", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "normal_summoned" } }) end, event = "normal_summoned", cost = function(g) if kit.pay(g, { op = "payLp", n = 2000 }) == false then return false end return true end, target = function(g) return kit.target(g, { t = "target", n = { min = 2, max = 2 }, where = "grave", who = "me", filter = { where = "grave", who = "me", kind = "monster", race = "Fiend" } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "attack" }) end }
end)

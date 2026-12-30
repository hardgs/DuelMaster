-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(16984449, "Blazewing Butterfly", function(c)
  c:ignition{ range = { "monster" }, description = "You can Tribute this card", condition = function(g) return kit.check_cond(g, { t = "unknown" }) end, cost = function(g) if kit.pay(g, { op = "tributeSelf" }) == false then return false end return true end, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { where = "grave", who = "me", kind = "monster", names = { "blazewing butterfly" }, exclude = "blazewing butterfly" } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "attack" }) end }
end)

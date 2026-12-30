-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(79783880, "Shiranui Spectralsword Shade", function(c)
  c:ignition{ range = { "monster" }, description = "You can Tribute this card", limit = { count = 1, per = "turn", scope = "name" }, cost = function(g) if kit.pay(g, { op = "tributeSelf" }) == false then return false end return true end, target = function(g) return kit.target(g, { t = "target", n = { min = 2, max = 2 }, where = "banished", who = "me", filter = { where = "banished", who = "me", kind = "monster", race = "Zombie", names = { "shiranui spectralsword shade" }, exclude = "shiranui spectralsword shade" } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "defense" }) end }
end)

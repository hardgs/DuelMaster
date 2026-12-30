-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(66059345, "Materiactor Meltthrough", function(c)
  c:ignition{ range = { "monster" }, description = "You can pay 1500 LP;", limit = { count = 1, per = "turn", scope = "name" }, cost = function(g) if kit.pay(g, { op = "payLp", n = 1500 }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "extra", filter = { where = "extra", who = "me", kind = "monster", names = { "materiactor" }, exclude = "xyz monsters", level = 3, isNormal = true, isXyz = true }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)

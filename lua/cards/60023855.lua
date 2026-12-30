-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(60023855, "Baby Spider", function(c)
  c:ignition{ range = { "monster" }, description = "You can Tribute 1 DARK monster;", limit = { count = 1, per = "turn", scope = "name" }, cost = function(g) if kit.pay(g, { op = "tribute", n = 1, filter = { where = "field", who = "both", kind = "monster", attribute = "DARK" } }) == false then return false end if kit.pay(g, { op = "payLpHalf" }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "attack" }) end }
end)

-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(12255007, "Performapal Fireflux", function(c)
  c:ignition{ range = { "spell" }, description = "You can Tribute 1 \"Performapal\" monster;", cost = function(g) if kit.pay(g, { op = "tribute", n = 1, filter = { where = "field", who = "both", kind = "monster", names = { "performapal" } } }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "negateAttack" }) end }
end)

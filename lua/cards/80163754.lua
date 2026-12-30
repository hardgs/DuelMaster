-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(80163754, "Burst Breath", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Tribute 1 Dragon-Type monster;", cost = function(g) if kit.pay(g, { op = "tribute", n = 1, filter = { where = "field", who = "both", kind = "monster", race = "Dragon" } }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { where = "field", who = "both", kind = "monster", faceUp = true }, n = { min = 1, max = 99, all = true } } }) end }
end)

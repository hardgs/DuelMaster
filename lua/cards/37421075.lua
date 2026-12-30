-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(37421075, "Degen-Force", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Tribute 1 Level 4 or higher Dinosaur-Type monster;", cost = function(g) if kit.pay(g, { op = "tribute", n = 1, filter = { where = "field", who = "both", kind = "monster", race = "Dinosaur", levelMin = 4 } }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", race = "Reptile", levelMax = 3 }, n = { min = 2, max = 2 } }, pos = "attack" }) end }
end)

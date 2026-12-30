-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(22431243, "Ultra Evolution Pill", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Tribute 1 Reptile monster;", cost = function(g) if kit.pay(g, { op = "tribute", n = 1, filter = { where = "field", who = "both", kind = "monster", race = "Reptile" } }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", race = "Dinosaur" }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)

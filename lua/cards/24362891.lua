-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(24362891, "Evo-Instant", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Tribute 1 Reptile-Type monster;", cost = function(g) if kit.pay(g, { op = "tribute", n = 1, filter = { where = "field", who = "both", kind = "monster", race = "Reptile" } }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "evolsaur" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)

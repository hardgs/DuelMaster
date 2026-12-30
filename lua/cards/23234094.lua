-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(23234094, "Evolsaur Elias", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 Level 6 or lower FIRE Dinosaur-Type monster from your hand.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", race = "Dinosaur", attribute = "FIRE", levelMax = 6 }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)

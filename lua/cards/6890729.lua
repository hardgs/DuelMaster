-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(6890729, "Bonding - DHO", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Special Summon 1 \"Water Dragon Cluster\" from your hand or GY.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", race = "Dragon", attribute = "WATER", names = { "water dragon cluster" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)

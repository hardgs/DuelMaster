-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(21179143, "Reptilianne Spawn", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Special Summon 2 \"Reptilianne Tokens\" (Reptile-Type/EARTH/Level 1/ATK 0/DEF 0) to your side of the field.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "field", who = "me", kind = "monster", attribute = "EARTH", names = { "reptilianne tokens" }, level = 1, atk = 0, isToken = true }, n = { min = 2, max = 2 } }, pos = "attack" }) end }
end)

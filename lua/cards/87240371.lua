-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(87240371, "Beetrooper Descent", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Special Summon 1 \"Beetrooper Token\" (Insect/EARTH/Level 3/ATK 1000/DEF 1000), then if you control an Insect monster with 3000 or more ATK", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "field", who = "me", kind = "monster", race = "Insect", attribute = "EARTH", names = { "beetrooper token" }, level = 3, atkMin = 3000, isToken = true }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)

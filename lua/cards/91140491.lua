-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(91140491, "Seraphim Papillion", function(c)
  c:quick{ range = { "monster" }, speed = 2, description = "Special Summon 1 Level 4 or lower Insect monster from your GY in Defense Position.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { where = "grave", who = "me", kind = "monster", pos = "defense", race = "Insect", levelMax = 4 }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)

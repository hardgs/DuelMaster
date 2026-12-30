-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(28062325, "Bamboo Scrap", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Special Summon 2 \"Plant Tokens\" (Plant-Type/EARTH/Level 1/ATK 800/DEF 500) to your opponent's side of the field in Defense Position.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "opponent", where = "deck", filter = { where = "field", who = "opponent", kind = "monster", pos = "defense", attribute = "EARTH", names = { "plant tokens" }, level = 1, atk = 800, isToken = true }, n = { min = 2, max = 2 } }, pos = "attack" }) end }
end)

-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(29843091, "Ojama Trio", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Special Summon 3 \"Ojama Tokens\" (Beast-Type/LIGHT/Level 2/ATK 0/DEF 1000) to your opponent's field in Defense Position.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "opponent", where = "deck", filter = { where = "field", who = "opponent", kind = "monster", pos = "defense", attribute = "LIGHT", names = { "ojama tokens" }, level = 2, atk = 0, isToken = true }, n = { min = 3, max = 3 } }, pos = "attack" }) end }
end)

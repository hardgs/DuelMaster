-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(56495147, "Swordsoul of Taia", function(c)
  c:ignition{ range = { "monster" }, description = "Special Summon 1 \"Swordsoul Token\" (Wyrm/Tuner/WATER/Level 4/ATK 0/DEF 0).", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "both", where = "deck", filter = { where = "field", who = "both", kind = "monster", attribute = "WATER", names = { "swordsoul token" }, level = 4, atk = 0, typeInc = "Tuner", isToken = true }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)

-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(22493811, "Multiplication of Ants", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Special Summon 2 \"Army Ant Tokens\" (Insect-Type/EARTH/Level 4/ATK 500/DEF 1200) on your side of the field.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "field", who = "me", kind = "monster", attribute = "EARTH", names = { "army ant tokens" }, level = 4, atk = 500, isToken = true }, n = { min = 2, max = 2 } }, pos = "attack" }) end }
end)

-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(41456841, "Metamorphosed Insect Queen", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 \"Insect Monster Token\" (Insect/EARTH/Level 1/ATK 100/DEF 100).", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "both", where = "deck", filter = { where = "field", who = "both", kind = "monster", attribute = "EARTH", names = { "insect monster token" }, level = 1, atk = 100, isToken = true }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)

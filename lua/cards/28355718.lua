-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(28355718, "Destiny HERO - Double Dude", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 2 \"Double Dude Tokens\" (Warrior-Type/DARK/Level 4/ATK 1000/DEF 1000).", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "both", where = "deck", filter = { where = "field", who = "both", kind = "monster", attribute = "DARK", names = { "double dude tokens" }, level = 4, atk = 1000, isToken = true }, n = { min = 2, max = 2 } }, pos = "attack" }) end }
end)

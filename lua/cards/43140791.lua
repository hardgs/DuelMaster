-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(43140791, "Worm Bait", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Special Summon 2 \"Worm Tokens\" (Insect/EARTH/Level 1/ATK 0/DEF 0).", condition = function(g) return kit.check_cond(g, { t = "control", who = "me", filter = { where = "field", who = "both", kind = "monster", race = "Insect" }, n = { min = 1, max = 1 } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "both", where = "deck", filter = { where = "field", who = "both", kind = "monster", attribute = "EARTH", names = { "worm tokens" }, level = 1, atk = 0, isToken = true }, n = { min = 2, max = 2 } }, pos = "attack" }) end }
end)

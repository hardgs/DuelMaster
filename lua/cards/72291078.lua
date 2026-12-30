-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(72291078, "Mecha Phantom Beast O-Lion", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 \"Mecha Phantom Beast Token\" (Machine-Type/WIND/Level 3/ATK 0/DEF 0).", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "both", where = "deck", filter = { where = "field", who = "both", kind = "monster", race = "Beast", attribute = "WIND", names = { "mecha phantom beast token" }, level = 3, atk = 0, isToken = true }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)

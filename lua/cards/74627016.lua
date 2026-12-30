-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(74627016, "T.G. Tank Grub", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 \"T.G. Token\" (Machine/EARTH/Level 1/ATK 0/DEF 0) in Attack Position.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "both", where = "deck", filter = { where = "field", who = "both", kind = "monster", pos = "attack", attribute = "EARTH", names = { "t.g. token" }, level = 1, atk = 0, isToken = true }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)

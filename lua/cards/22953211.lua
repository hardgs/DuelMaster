-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(22953211, "Bellcat Fighter", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 \"Bellcat Token\" (Machine/WIND/Level 4/ATK 2000/DEF 2000) in Defense Position.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "both", where = "deck", filter = { where = "field", who = "both", kind = "monster", pos = "defense", attribute = "WIND", names = { "bellcat token" }, level = 4, atk = 2000, isToken = true }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)

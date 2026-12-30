-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(62543393, "Lekunga", function(c)
  c:ignition{ range = { "monster" }, description = "Special Summon 1 \"Lekunga Token\" (Plant-Type/WATER/Level 2/ATK 700/DEF 700) in Attack Position.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "both", where = "deck", filter = { where = "field", who = "both", kind = "monster", pos = "attack", attribute = "WATER", names = { "lekunga token" }, level = 2, atk = 700, isToken = true }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)

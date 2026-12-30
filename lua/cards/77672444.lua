-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(77672444, "Motor Frenzy", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 2 \"Engine Tokens\" (Machine/EARTH/Level 1/ATK 200/DEF 200) in Attack Position.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "both", where = "deck", filter = { where = "field", who = "both", kind = "monster", pos = "attack", attribute = "EARTH", names = { "engine tokens" }, level = 1, atk = 200, isToken = true }, n = { min = 2, max = 2 } }, pos = "attack" }) end }
end)

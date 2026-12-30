-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(70950698, "Boot Staggered", function(c)
  c:ignition{ range = { "hand" }, description = "You can Special Summon this card from your hand.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 \"Stag Token\" (Cyberse/EARTH/Level 1/ATK 0/DEF 0).", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "both", where = "deck", filter = { where = "field", who = "both", kind = "monster", attribute = "EARTH", names = { "stag token" }, level = 1, atk = 0, isToken = true }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)

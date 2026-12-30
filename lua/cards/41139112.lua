-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(41139112, "Summon Dice", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 monster from your GY.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { where = "grave", who = "me", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 Level 5 or higher monster from your hand.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", levelMin = 5 }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)

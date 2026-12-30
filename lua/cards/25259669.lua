-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(25259669, "Goblindbergh", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 Level 4 or lower monster from your hand, also, after that", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", levelMax = 4 }, n = { min = 1, max = 1 } }, pos = "attack" }) kit.op(g, { op = "changePos", sel = { t = "self" }, pos = "defense" }) end }
end)

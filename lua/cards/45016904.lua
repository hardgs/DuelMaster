-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(45016904, "Tao Tao the Chanter", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 Level 3 or higher Illusion monster from your hand or GY, or if you took 2000 or more damage", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", race = "Illusion", levelMin = 3 }, n = { min = 2000, max = 99, minOnly = true } }, pos = "attack" }) end }
end)

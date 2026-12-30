-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(51303014, "Wattsychic Fighting Porter", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Special Summon up to 2 Level 3 or lower LIGHT monsters from your hand.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", attribute = "LIGHT", levelMax = 3 }, n = { min = 0, max = 2 } }, pos = "attack" }) end }
end)

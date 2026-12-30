-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(76442616, "HERO's Bond", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Special Summon 2 Level 4 or lower \"Elemental HERO\" monsters from your hand.", condition = function(g) return kit.check_cond(g, { t = "control", who = "me", filter = { where = "field", who = "both", kind = "monster", faceUp = true, names = { "hero" } }, n = { min = 1, max = 1 } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", names = { "elemental hero" }, levelMax = 4 }, n = { min = 2, max = 2 } }, pos = "attack" }) end }
end)

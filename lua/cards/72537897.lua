-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(72537897, "Obedience Schooled", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Special Summon 3 Level 2 or lower Beast-Type Effect Monsters with different names from your Deck.", condition = function(g) return kit.check_cond(g, { t = "control", who = "me", filter = { where = "field", who = "both", kind = "monster" }, n = { min = 0, max = 0 } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", race = "Beast", levelMax = 2, isEffect = true }, n = { min = 3, max = 3 } }, pos = "attack" }) end }
end)

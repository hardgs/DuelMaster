-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(56681873, "Terratiger, the Empowered Warrior", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 Level 4 or lower Normal Monster from your hand in Defense Position.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", pos = "defense", levelMax = 4, isNormal = true }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)

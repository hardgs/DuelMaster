-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(54656181, "Colonel on C-String", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 2 Level 4 or lower Warrior monsters with different names from your hand in Defense Position.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", pos = "defense", race = "Warrior", levelMax = 4 }, n = { min = 2, max = 2 } }, pos = "attack" }) end }
end)

-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(28890974, "Celestial Transformation", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Special Summon 1 Fairy monster from your hand.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", race = "Fairy" }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)

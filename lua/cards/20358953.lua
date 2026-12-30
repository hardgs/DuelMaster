-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(20358953, "Shark Cruiser", function(c)
  c:ignition{ range = { "monster" }, description = "you can Special Summon up to 2 Level 4 or lower WATER monsters from your Deck.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", attribute = "WATER", levelMax = 4 }, n = { min = 0, max = 2 } }, pos = "attack" }) end }
end)

-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(26462013, "Primite Dragon Nether Berzelius", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 Normal Monster from your Deck in Defense Position.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", pos = "defense", isNormal = true }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)

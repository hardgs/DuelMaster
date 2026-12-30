-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(25373678, "Vortex the Whirlwind", function(c)
  c:ignition{ range = { "monster" }, description = "you can Special Summon 1 Level 4 or lower Winged Beast-Type monster from your Deck.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", race = "Beast", levelMax = 4 }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)

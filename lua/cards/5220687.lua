-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(5220687, "Super-Nimble Mega Hamster", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 Level 3 or lower Beast-Type monster from your Deck in face-down Defense Position.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", faceUp = false, pos = "defense", race = "Beast", levelMax = 3 }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)

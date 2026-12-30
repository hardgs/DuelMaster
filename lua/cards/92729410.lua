-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(92729410, "Baby Raccoon Ponpoko", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 Level 2 Beast-Type monster from your Deck in face-down Defense Position, except \"Baby Raccoon Ponpoko\".", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", faceUp = false, pos = "defense", race = "Beast", names = { "baby raccoon ponpoko" }, exclude = "baby raccoon ponpoko", level = 2 }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)

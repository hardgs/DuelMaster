-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(68989981, "Samurai Skull", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 Level 4 or lower Zombie monster from your Deck, except \"Samurai Skull\".", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", race = "Zombie", names = { "samurai skull" }, exclude = "samurai skull", levelMax = 4 }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)

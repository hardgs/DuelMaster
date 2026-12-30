-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(90075978, "W Nebula Meteorite", function(c)
  c:activate{ description = "you can Special Summon 1 Level 7 or higher LIGHT Reptile-Type monster from your Deck.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", race = "Reptile", attribute = "LIGHT", levelMin = 7 }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)

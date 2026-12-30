-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(20612097, "Eldlixir of Scarlet Sanguine", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Special Summon 1 Zombie monster from your Deck or GY, but if you control no \"Eldlich\" monsters", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", race = "Zombie", names = { "eldlich" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)

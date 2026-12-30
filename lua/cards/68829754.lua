-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(68829754, "Eldlixir of Black Awakening", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Special Summon 1 Zombie monster from your hand or Deck in Defense Position, but if you control no \"Eldlich\" monsters", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", pos = "defense", race = "Zombie", names = { "eldlich" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)

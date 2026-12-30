-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(45898858, "Bonding - H2O", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Special Summon 1 \"Water Dragon\" from your hand, Deck, or GY.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", attribute = "WATER", names = { "water dragon" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)

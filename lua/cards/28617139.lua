-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(28617139, "Simorgh Onslaught", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "add 2 \"Simorgh\" monsters with different Attributes from your Deck to your hand.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "simorgh" }, exclude = "deck" }, n = { min = 2, max = 2 } }, reveal = true }) end }
end)

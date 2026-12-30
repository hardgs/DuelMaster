-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(66127916, "Fusion Reserve", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "add 1 of the Fusion Materials whose name is specifically listed on that card from your Deck to your hand, then you can add 1 \"Polymerization\" from your Graveyard to your hand.", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "polymerization" }, exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)

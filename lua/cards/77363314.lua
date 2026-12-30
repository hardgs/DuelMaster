-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(77363314, "Krystal Dragon", function(c)
  c:ignition{ range = { "monster" }, description = "You can add 1 Level 8 Dragon-Type monster from your Deck to your hand.", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", race = "Dragon", level = 8, exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)

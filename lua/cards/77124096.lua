-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(77124096, "Dark Contact", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Add 1 \"Supreme King's Castle\" or \"Dark Fusion\" from your Deck to your hand.", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", attribute = "DARK", names = { "supreme king's castle" }, exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)

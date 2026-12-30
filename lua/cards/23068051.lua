-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(23068051, "Waterfall of Dragon Souls", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Add 1 Wyrm monster from your Deck to your hand.", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", race = "Wyrm", exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)

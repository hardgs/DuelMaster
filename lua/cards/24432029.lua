-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(24432029, "Genex Blastfan", function(c)
  c:ignition{ range = { "monster" }, description = "you can add 1 DARK \"Genex\" monster from your Deck to your hand.", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", attribute = "DARK", names = { "genex" }, exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)

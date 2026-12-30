-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(67111213, "Gishki Abyss", function(c)
  c:ignition{ range = { "monster" }, description = "You can add 1 \"Gishki\" monster with 1000 or less DEF from your Deck to your hand, except \"Gishki Abyss\".", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "gishki" }, exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)

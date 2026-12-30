-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(27217742, "Brohunder", function(c)
  c:ignition{ range = { "monster" }, description = "You can add 1 Level 4 LIGHT Thunder-Type monster from your Deck to your hand, except \"Brohunder\".", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", race = "Thunder", attribute = "LIGHT", names = { "brohunder" }, exclude = "deck", level = 4 }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)

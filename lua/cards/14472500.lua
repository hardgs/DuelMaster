-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(14472500, "Gokipon", function(c)
  c:ignition{ range = { "monster" }, description = "You can add 1 Insect monster with 1500 or less ATK from your Deck to your hand.", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", race = "Insect", atkMax = 1500, exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)

-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(83293635, "Seventh Force", function(c)
  c:activate{ range = { "hand" }, description = "you can add 1 \"Seventh\" or \"Barian's\" Spell/Trap, or 1 \"Rank-Up-Magic\" Quick-Play Spell, except \"Seventh Force\", from your Deck to your hand.", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "seventh" }, exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)

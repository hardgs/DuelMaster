-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(92644052, "Performapal Duelist Extraordinaire", function(c)
  c:ignition{ range = { "spell" }, description = "You can return this card to the hand", operation = function(g) kit.op(g, { op = "toHand", sel = { t = "self" } }) end }
  c:ignition{ range = { "monster" }, description = "You can add 1 \"Supreme King Dragon\" monster, \"Supreme King Gate\" monster, or \"Soul of the Supreme King\" from your Deck to your hand.", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "supreme king dragon" }, exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)

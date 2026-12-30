-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(59048135, "Augmented Heraldry", function(c)
  c:ignition{ range = { "monster" }, description = "add 1 \"Heraldry\" Spell/Trap Card from your Deck to your hand, except \"Augmented Heraldry\".", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "heraldry" }, exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)

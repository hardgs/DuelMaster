-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(51391183, "Abyss Actor - Wild Hope", function(c)
  c:ignition{ range = { "monster" }, description = "You can add 1 \"Abyss Actor\" card from your Deck to your hand, except \"Abyss Actor - Wild Hope\".", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "abyss actor" }, exclude = "abyss actor - wild hope" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)

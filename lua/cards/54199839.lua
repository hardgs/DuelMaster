-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(54199839, "Metaphys Ascension", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "draw 1 card", operation = function(g) kit.op(g, { op = "draw", n = 1, who = "me" }) end }
  c:activate{ description = "You can add 1 \"Metaphys\" card from your Deck to your hand, except \"Metaphys Ascension\".", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "metaphys" }, exclude = "metaphys ascension" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)

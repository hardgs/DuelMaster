-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(44994712, "Predaplant Longinephila", function(c)
  c:ignition{ range = { "monster" }, description = "You can add 1 \"Predap\" card from your Deck to your hand, except \"Predaplant Longinephila\".", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "predap" }, exclude = "predaplant longinephila" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)

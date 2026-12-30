-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(80577258, "The Weather Snowy Canvas", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "add 1 \"The Weather\" card from your Deck to your hand, also you cannot add cards from your Deck to your hand for the rest of this turn, except by drawing them.", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "the weather" }, exclude = "by drawing them" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)

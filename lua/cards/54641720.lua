-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(54641720, "Destiny HERO - Dreadnought Master", function(c)
  c:ignition{ range = { "monster" }, description = "You can add 2 cards from your Deck to your hand, that are \"Destiny HERO\" monsters and/or mention a \"Destiny HERO\" monster by name.", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "destiny hero" } }, n = { min = 2, max = 2 } }, reveal = true }) end }
end)

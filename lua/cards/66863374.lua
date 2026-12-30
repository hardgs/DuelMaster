-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(66863374, "Test Panther", function(c)
  c:ignition{ range = { "monster" }, description = "You can add 1 \"Gladiator Beast\" card from your Deck to your hand.", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "gladiator beast" } }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)

-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(16480084, "Evolsaur Pelta", function(c)
  c:ignition{ range = { "monster" }, description = "You can add 1 \"Evoltile\" monster from your Deck to your hand.", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "evoltile" } }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)

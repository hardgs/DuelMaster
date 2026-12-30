-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(84206435, "Medallion of the Ice Barrier", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Add 1 \"Ice Barrier\" monster from your Deck to your hand.", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "ice barrier" } }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)

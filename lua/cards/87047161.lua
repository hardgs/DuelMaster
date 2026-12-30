-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(87047161, "Mermaid Shark", function(c)
  c:ignition{ range = { "monster" }, description = "You can add 1 Level 3, 4 or 5 Fish-Type monster from your Deck to your hand.", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", race = "Fish", level = 3, exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)

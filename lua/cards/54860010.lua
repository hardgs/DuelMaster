-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(54860010, "Worm Prince", function(c)
  c:ignition{ range = { "monster" }, description = "you can add 1 Reptile-Type \"Worm\" monster from your Deck to your hand.", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", race = "Reptile", names = { "worm" }, exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) kit.op(g, { op = "destroy", sel = { t = "self" } }) end }
end)

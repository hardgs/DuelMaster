-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(63223467, "Rai-Mei", function(c)
  c:ignition{ range = { "monster" }, description = "you can add 1 Level 2 or lower LIGHT monster from your Deck to your hand.", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", attribute = "LIGHT", levelMax = 2, exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)

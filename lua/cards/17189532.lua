-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(17189532, "Phantom Bounzer", function(c)
  c:ignition{ range = { "monster" }, description = "You can add 2 \"Bounzer\" cards from your Deck to your hand.", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "bounzer" } }, n = { min = 2, max = 2 } }, reveal = true }) end }
end)

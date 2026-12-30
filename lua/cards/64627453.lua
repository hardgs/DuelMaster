-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(64627453, "Ojama Blue", function(c)
  c:ignition{ range = { "monster" }, description = "You can add 2 \"Ojama\" cards from your Deck to your hand.", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "ojama" } }, n = { min = 2, max = 2 } }, reveal = true }) end }
end)

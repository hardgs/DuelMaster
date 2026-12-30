-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(75064463, "Harpie Queen", function(c)
  c:ignition{ range = { "monster" }, description = "add 1 \"Harpies' Hunting Ground\" from your Deck to your hand.", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "harpies' hunting ground" } }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)

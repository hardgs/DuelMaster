-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(61901281, "Black Dragon Collapserpent", function(c)
  c:ignition{ range = { "monster" }, description = "You can add 1 \"White Dragon Wyverburster\" from your Deck to your hand.", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", race = "Dragon", names = { "white dragon wyverburster" } }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)

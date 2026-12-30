-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(26902560, "Fusion Sage", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Add 1 \"Polymerization\" from your Deck to your hand.", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "polymerization" } }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)

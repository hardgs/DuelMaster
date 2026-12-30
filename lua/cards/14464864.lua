-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(14464864, "Gleipnir, the Fetters of Fenrir", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Add 1 \"Nordic\" monster from your Deck to your hand.", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "nordic" } }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)

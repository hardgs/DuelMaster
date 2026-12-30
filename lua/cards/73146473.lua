-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(73146473, "Cross Porter", function(c)
  c:ignition{ range = { "monster" }, description = "you can add 1 \"Neo-Spacian\" monster from your Deck to your hand.", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "neo-spacian" } }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)

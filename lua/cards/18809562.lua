-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(18809562, "Magical Contract Door", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "add 1 Level 7 or 8 DARK monster from your Deck to your hand.", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", attribute = "DARK", level = 7, exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)

-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(94681654, "Raptor Wing Strike", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "add 1 \"Blackwing\" monster from your Deck to your hand.", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "blackwing" } }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)

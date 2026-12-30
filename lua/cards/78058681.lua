-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(78058681, "Kewl Tune Synchro", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Add 1 \"Kewl Tune\" card from your Deck to your hand, except \"Kewl Tune Synchro\", then immediately after this effect resolves", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "kewl tune" }, exclude = "kewl tune synchro" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)

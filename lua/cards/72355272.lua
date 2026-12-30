-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(72355272, "Metaphys Nephthys", function(c)
  c:trigger{ range = { "banished" }, description = "add 1 \"Metaphys\" card from your Deck to your hand, except \"Metaphys Nephthys\".", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "banished" } }) end, event = "banished", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "metaphys" }, exclude = "metaphys nephthys" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)

-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(18378992, "Malefic Selector", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "add 2 \"Malefic\" cards from your Deck to your hand, except \"Malefic Selector\", with different names from each other and from the banished cards.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "malefic" }, exclude = "malefic selector" }, n = { min = 2, max = 2 } }, reveal = true }) end }
end)

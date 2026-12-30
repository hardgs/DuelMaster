-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(2364438, "Mayakashi Return", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Take 1 \"Mayakashi\" card from your Deck, except \"Mayakashi Return\", and either add it to your hand or send it to the GY.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "both", where = "deck", filter = { where = "deck", who = "both", kind = "monster", names = { "mayakashi" }, exclude = "mayakashi return" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)

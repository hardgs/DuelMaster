-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(23093373, "Selettrice Vaalmonica", function(c)
  c:ignition{ range = { "monster" }, description = "You can add 1 \"Vaalmonica\" card from your Deck to your hand, except \"Selettrice Vaalmonica\".", limit = { count = 1, per = "turn", scope = "name", group = "shared" }, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "vaalmonica" }, exclude = "selettrice vaalmonica" }, n = { min = 1, max = 1 } }, reveal = true }) end }
  c:ignition{ range = { "monster" }, description = "You can add this card to your hand.", limit = { count = 1, per = "turn", scope = "name", group = "shared" }, operation = function(g) kit.op(g, { op = "toHand", sel = { t = "self" } }) end }
end)

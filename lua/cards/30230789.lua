-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(30230789, "Karakuri Merchant mdl 177 \"Inashichi\"", function(c)
  c:trigger{ range = { "monster" }, description = "add 1 \"Karakuri\" card from your Deck to your hand.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "normal_summoned" } }) end, mandatory = true, event = "normal_summoned", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "karakuri" } }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)

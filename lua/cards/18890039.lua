-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(18890039, "Libromancer First Appearance", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "You can add 1 \"Libromancer\" monster from your Deck to your hand, with a different name than the cards you control.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "chain" }) end, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "libromancer" } }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)

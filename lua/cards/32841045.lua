-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(32841045, "Magical Musketeer Caspar", function(c)
  c:quick{ range = { "monster" }, speed = 2, description = "You can add 1 \"Magical Musket\" card from your Deck to your hand, but not a card with the same name as that activated card.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "chain", kind = "spell" }) end, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "magical musket" } }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)

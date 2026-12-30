-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(21893603, "Lee the World Chalice Fairy", function(c)
  c:ignition{ range = { "monster" }, description = "You can add 1 \"World Chalice\" monster from your Deck to your hand.", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "world chalice" } }, n = { min = 1, max = 1 } }, reveal = true }) end }
  c:ignition{ range = { "grave" }, description = "add this card to your hand.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "selfLocation", where = "grave" }) end, operation = function(g) kit.op(g, { op = "toHand", sel = { t = "self" } }) end }
end)

-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(94722358, "Maliss <C> MTP-07", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Add 1 \"Maliss\" monster from your Deck to your hand, then if you control a \"Maliss\" Link Monster", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "maliss" }, isLink = true }, n = { min = 1, max = 1 } }, reveal = true }) end }
  c:activate{ description = "you can banish 1 card on the field.", operation = function(g) kit.op(g, { op = "banish", sel = { t = "cards", who = "both", where = "field", filter = { where = "field", who = "both", kind = "any" }, n = { min = 1, max = 1 } } }) end }
end)

-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(21368442, "S-Force Gravitino", function(c)
  c:ignition{ range = { "monster" }, description = "You can add 1 \"S-Force\" card from your Deck to your hand, except \"S-Force Gravitino\".", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "s-force" }, exclude = "s-force gravitino" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)

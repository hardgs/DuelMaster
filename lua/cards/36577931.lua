-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(36577931, "Despian Tragedy", function(c)
  c:ignition{ range = { "monster" }, description = "You can add 1 \"Despia\" monster from your Deck to your hand, except \"Despian Tragedy\".", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "despia" }, exclude = "despian tragedy" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)

-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(2759860, "Graydle Impact", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "destroy them.", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "me", filter = { where = "field", who = "me", kind = "any", names = { "graydle" } } }) end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
  c:activate{ range = { "hand" }, description = "You can add 1 \"Graydle\" card from your Deck to your hand.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "graydle" } }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)

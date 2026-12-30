-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(72648577, "D/D/D Human Resources", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "you can add 2 \"D/D\" monsters from your Deck to your hand.", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "d/d" } }, n = { min = 2, max = 2 } }, reveal = true }) end }
end)

-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(16188701, "Lady Debug", function(c)
  c:ignition{ range = { "monster" }, description = "You can add 1 Level 3 or lower Cyberse monster from your Deck to your hand.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", race = "Cyberse", levelMax = 3, exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)

-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(51083544, "Frost Tiger", function(c)
  c:ignition{ range = { "monster" }, description = "You can add 1 Level 5 or higher WATER Spellcaster monster or 1 \"Twin Pillars of Ice\" from your Deck to your hand.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", race = "Spellcaster", attribute = "WATER", names = { "twin pillars of ice" }, levelMin = 5, exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)

-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(46083111, "Krawler Dendrite", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 2 \"Krawler\" monsters with different names from your Deck in face-down Defense Position, except \"Krawler Dendrite\".", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", faceUp = false, pos = "defense", names = { "krawler" }, exclude = "krawler dendrite" }, n = { min = 2, max = 2 } }, pos = "attack" }) end }
end)

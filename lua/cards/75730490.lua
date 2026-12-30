-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(75730490, "Ariane the Labrynth Servant", function(c)
  c:ignition{ range = { "monster" }, description = "Special Summon 1 Level 4 or lower Fiend monster from your Deck in Defense Position, except \"Ariane the Labrynth Servant\".", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", pos = "defense", race = "Fiend", names = { "ariane the labrynth servant" }, exclude = "ariane the labrynth servant", levelMax = 4 }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
  c:ignition{ range = { "monster" }, description = "You can draw 1 card", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "draw", n = 1, who = "me" }) end }
end)

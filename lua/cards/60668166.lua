-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(60668166, "Naturia Cherries", function(c)
  c:ignition{ range = { "monster" }, description = "you can Special Summon up to 2 \"Naturia Cherries\" from your Deck in face-down Defense Position.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", faceUp = false, pos = "defense", names = { "naturia cherries" } }, n = { min = 0, max = 2 } }, pos = "attack" }) end }
end)

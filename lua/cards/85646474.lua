-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(85646474, "Gravekeeper's Nobleman", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 \"Gravekeeper's\" monster from your Deck in face-down Defense Position, except \"Gravekeeper's Nobleman\".", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", faceUp = false, pos = "defense", names = { "gravekeeper's" }, exclude = "gravekeeper's nobleman" }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)

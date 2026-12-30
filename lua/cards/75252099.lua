-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(75252099, "Bird of Roses", function(c)
  c:ignition{ range = { "monster" }, description = "you can Special Summon 2 Plant-Type Tuner monsters from your Deck in face-up Defense Position.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", faceUp = true, pos = "defense", race = "Plant", typeInc = "Tuner" }, n = { min = 2, max = 2 } }, pos = "attack" }) end }
end)

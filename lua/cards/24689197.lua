-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(24689197, "Aromalilith Rosalina", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 non-Tuner \"Aroma\" monster from your Deck, also you cannot Special Summon for the rest of this turn, except Plant monsters.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", race = "Plant", names = { "aroma" }, exclude = "plant monsters", nonTuner = true }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)

-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(91662792, "Gusto Egul", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 Level 4 or lower non-Tuner \"Gusto\" monster from your Deck.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "gusto" }, levelMax = 4, nonTuner = true }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)

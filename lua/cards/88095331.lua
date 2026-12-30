-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(88095331, "Evoltile Najasho", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 \"Evolsaur\" monster from your Deck.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "evolsaur" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)

-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(52792430, "Predaplant Spinodionaea", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 \"Predaplant\" monster from your Deck, except \"Predaplant Spinodionaea\".", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "predaplant" }, exclude = "predaplant spinodionaea" }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)

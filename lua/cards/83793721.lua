-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(83793721, "Flowering Etoile the Melodious Magnificat", function(c)
  c:quick{ range = { "monster" }, speed = 2, description = "You can Special Summon 1 \"Melodious\" monster from your Deck or Extra Deck, except \"Flowering Etoile the Melodious Magnificat\".", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "extra", filter = { where = "extra", who = "me", kind = "monster", names = { "melodious" }, exclude = "flowering etoile the melodious magnificat" }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)

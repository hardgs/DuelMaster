-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(59057152, "Noble Knight Medraut", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 \"Noble Knight\" monster from your Deck in Defense Position, except \"Noble Knight Medraut\"", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", pos = "defense", names = { "noble knight" }, exclude = "noble knight medraut" }, n = { min = 1, max = 1 } }, pos = "defense" }) end }
end)

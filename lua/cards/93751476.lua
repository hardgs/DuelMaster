-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(93751476, "Brotherhood of the Fire Fist - Caribou", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 Level 4 \"Fire Fist\" monster from your Deck, except \"Brotherhood of the Fire Fist - Caribou\".", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", attribute = "FIRE", names = { "fire fist" }, exclude = "brotherhood of the fire fist - caribou", level = 4 }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)

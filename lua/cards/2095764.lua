-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(2095764, "Bixi, Water of the Yang Zing", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 \"Yang Zing\" monster from your Deck in Attack Position, except \"Bixi, Water of the Yang Zing\".", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", pos = "attack", attribute = "WATER", names = { "yang zing" }, exclude = "bixi, water of the yang zing" }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)

-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(65536818, "Denglong, First of the Yang Zing", function(c)
  c:ignition{ range = { "monster" }, description = "You can add 1 \"Yang Zing\" card from your Deck to your hand.", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "yang zing" } }, n = { min = 1, max = 1 } }, reveal = true }) end }
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 \"Yang Zing\" monster from your Deck.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "yang zing" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)

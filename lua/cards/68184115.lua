-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(68184115, "Inzektor Dragonfly", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 \"Inzektor\" monster from your Deck, except \"Inzektor Dragonfly\".", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "inzektor" }, exclude = "inzektor dragonfly" }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)

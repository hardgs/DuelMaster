-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(336369, "Gusto Squirro", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 Level 5 or higher \"Gusto\" monster from your Deck.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "gusto" }, levelMin = 5 }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)

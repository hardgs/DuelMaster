-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(44478599, "Sunavalon Melias", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 \"Sunseed Genius Loci\" from your GY.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { where = "grave", who = "me", kind = "monster", names = { "sunseed genius loci" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)

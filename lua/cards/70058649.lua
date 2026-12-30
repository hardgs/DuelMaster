-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(70058649, "Clown Crew Soiree Operations", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Special Summon up to 2 \"Clown Crew\" monsters from your Deck and/or Extra Deck, ignoring their Summoning conditions.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "extra", filter = { where = "extra", who = "me", kind = "monster", names = { "clown crew" } }, n = { min = 0, max = 2 } }, pos = "attack" }) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "clown crew" } }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)

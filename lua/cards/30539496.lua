-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(30539496, "True King Lithosagym, the Disaster", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 non-EARTH Wyrm monster from your GY.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { where = "grave", who = "me", kind = "monster", race = "Wyrm", attribute = "EARTH" }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)

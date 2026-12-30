-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(23639291, "Raging Cloudian", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Special Summon 1 of those monsters from your Graveyard in Attack Position and place 1 Fog Counter on it.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { where = "grave", who = "me", kind = "monster", pos = "attack" }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)

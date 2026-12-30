-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(6148016, "Geargiagear", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Special Summon 2 \"Geargiano\" monsters from your Deck and increase their Levels by 1.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "geargiano" } }, n = { min = 2, max = 2 } }, pos = "attack" }) end }
end)

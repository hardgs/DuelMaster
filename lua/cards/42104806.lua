-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(42104806, "Revelation of Hope", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Special Summon 1 Rank 8 Dragon Xyz Monster from your Extra Deck (this is treated as an Xyz Summon).", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "extra", filter = { where = "extra", who = "me", kind = "monster", race = "Dragon", level = 8, isXyz = true }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)

-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(36429703, "Raidraptor - Wise Strix", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 Level 4 DARK Winged Beast monster from your Deck in Defense Position, but negate its effects, also it cannot be used as Link Material.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", pos = "defense", race = "Beast", attribute = "DARK", level = 4 }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)

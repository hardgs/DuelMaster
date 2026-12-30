-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(13243124, "Favorite HERO Flame Wingman", function(c)
  c:ignition{ range = { "monster" }, description = "you can Special Summon 1 Level 4 or lower monster from your hand in Defense Position.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", pos = "defense", levelMax = 4 }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)

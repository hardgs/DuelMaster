-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(48736598, "Codebreaker Virus Berserker", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon up to 2 \"Codebreaker\" monsters from your hand and/or GY to any zone(s) a Link Monster(s) points to.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", names = { "codebreaker" }, isLink = true }, n = { min = 0, max = 2 } }, pos = "attack" }) end }
end)

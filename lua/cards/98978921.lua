-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(98978921, "Link Spider", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 Level 4 or lower Normal Monster from your hand to your zone this card points to.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", levelMax = 4, isNormal = true }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)

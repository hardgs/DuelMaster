-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(12450071, "Proxy F Magician", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 monster with 1000 or less ATK from your hand.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", atkMax = 1000 }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)

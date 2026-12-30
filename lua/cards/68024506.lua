-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(68024506, "Magical Musketeer Calamity", function(c)
  c:quick{ range = { "monster" }, speed = 2, description = "Special Summon it in Defense Position.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "chain", kind = "spell" }) end, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { where = "grave", who = "me", kind = "monster", names = { "magical musket" } } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "defense" }) end }
end)

-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(63492244, "Trickstar Light Arena", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Special Summon it in Defense Position, but negate its effects.", limit = { count = 1, per = "turn", scope = "name" }, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { where = "grave", who = "me", kind = "monster", names = { "trickstar" } } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "defense" }) end }
end)

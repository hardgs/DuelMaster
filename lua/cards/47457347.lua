-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(47457347, "Omega Summon", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Special Summon them in Defense Position.", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 99 }, where = "banished", who = "me", filter = { where = "banished", who = "me", kind = "monster", names = { "invoked" } } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "defense" }) end }
end)

-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(58811192, "Ritual Beast Ulti-Kimunfalcos", function(c)
  c:quick{ range = { "monster" }, speed = 2, description = "Special Summon them in Defense Position.", target = function(g) return kit.target(g, { t = "target", n = { min = 2, max = 2 }, where = "banished", who = "me", filter = { where = "banished", who = "me", kind = "monster", race = "Beast", names = { "ritual beast tamer" } } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "defense" }) end }
end)

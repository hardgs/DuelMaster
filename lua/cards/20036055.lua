-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(20036055, "The Traveler and the Burning Abyss", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Special Summon them in Defense Position.", limit = { count = 1, per = "turn", scope = "name" }, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 99 }, where = "grave", who = "me", filter = { where = "grave", who = "me", kind = "monster", names = { "burning abyss" } } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "defense" }) end }
end)

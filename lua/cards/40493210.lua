-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(40493210, "Magikey Locking", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Special Summon those monsters in Defense Position", target = function(g) return kit.target(g, { t = "target", n = { min = 0, max = 2 }, where = "grave", who = "me", filter = { where = "grave", who = "me", kind = "monster", names = { "magikey" }, isNormal = true } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "defense" }) end }
end)

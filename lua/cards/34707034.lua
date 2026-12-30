-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(34707034, "Abyss-squall", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Special Summon those targets in face-up Defense Position.", target = function(g) return kit.target(g, { t = "target", n = { min = 3, max = 3 }, where = "grave", who = "me", filter = { where = "grave", who = "me", kind = "monster", names = { "mermail" } } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "defense" }) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)

-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(17956906, "Final Light", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Special Summon them", limit = { count = 1, per = "turn", scope = "name" }, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 99, all = true }, where = "grave", who = "me", filter = { where = "grave", who = "me", kind = "monster", names = { "valkyrie" } } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "attack" }) end }
end)

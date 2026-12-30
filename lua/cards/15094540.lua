-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(15094540, "Goblin Biker Grand Crisis", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Special Summon them.", limit = { count = 1, per = "turn", scope = "name" }, target = function(g) return kit.target(g, { t = "target", n = { min = 5, max = 5 }, where = "banished", who = "me", filter = { where = "banished", who = "me", kind = "monster", names = { "goblin" } } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "attack" }) end }
end)

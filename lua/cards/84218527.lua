-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(84218527, "Fortune Lady Rewind", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Special Summon them, but shuffle them into the Deck during the End Phase.", limit = { count = 1, per = "turn", scope = "name" }, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 99 }, where = "banished", who = "me", filter = { where = "banished", who = "me", kind = "monster", names = { "fortune lady" } } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "attack" }) end }
end)

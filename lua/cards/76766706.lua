-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(76766706, "Chaos Seed", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "add it to your hand.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "control", who = "me", filter = { where = "field", who = "both", kind = "monster", attribute = "LIGHT" }, n = { min = 1, max = 1 } }) end, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "banished", who = "me", filter = { where = "banished", who = "me", kind = "monster", race = "Warrior", attribute = "LIGHT" } }) end, operation = function(g) kit.op(g, { op = "toHand", sel = { t = "target" } }) end }
end)

-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(54340229, "Sunavalon Bloom", function(c)
  c:activate{ range = { "set" }, speed = 3, description = "negate the effects of all face-up monsters your opponent currently controls.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "and", c = { { t = "chain" }, { t = "control", who = "me", filter = { where = "field", who = "both", kind = "monster", race = "Plant" }, n = { min = 4, max = 4 } } } }) end, operation = function(g) kit.op(g, { op = "negate", destroy = false }) end }
end)

-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(22634473, "Destined Rivals", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Negate the effects of all face-up monsters your opponent currently controls, until the end of this turn.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "control", who = "me", filter = { where = "field", who = "both", kind = "any", attribute = "DARK", names = { "blue-eyes white dragon" } }, n = { min = 1, max = 1 } }) end, operation = function(g) kit.op(g, { op = "negate", destroy = false }) end }
end)

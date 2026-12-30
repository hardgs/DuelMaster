-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(56619778, "Lyrilusc - Bird Strike", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Negate the effects of all face-up monsters your opponent currently controls, until the end of this turn.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "control", who = "me", filter = { where = "field", who = "both", kind = "monster", names = { "lyrilusc" } }, n = { min = 1, max = 1 } }) end, operation = function(g) kit.op(g, { op = "negate", destroy = false }) end }
end)

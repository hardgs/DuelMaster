-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(100465003, "Domain of the Dark Ruler", function(c)
  c:activate{ range = { "set" }, speed = 3, description = "Negate the activation", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "and", c = { { t = "control", who = "me", filter = { where = "field", who = "both", kind = "monster" }, n = { min = 0, max = 0 } }, { t = "chain", who = "opponent", kind = "spell" } } }) end, operation = function(g) kit.op(g, { op = "negate", destroy = false }) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)

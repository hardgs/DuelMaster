-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(3723262, "Wizard @Ignister", function(c)
  c:ignition{ range = { "monster" }, description = "change its battle position.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "control", who = "me", filter = { where = "extra", who = "both", kind = "monster", race = "Cyberse" }, n = { min = 1, max = 1 } }) end, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "opponent", filter = { where = "field", who = "opponent", kind = "monster" } }) end, operation = function(g) kit.op(g, { op = "changePos", sel = { t = "target" }, pos = "toggle" }) end }
end)

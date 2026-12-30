-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(27012717, "Fierce Tiger Monghu", function(c)
  c:ignition{ range = { "monster" }, description = "You can destroy all monsters on the field with less ATK than this card.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "phase", phase = "main1", who = "me" }) and kit.check_cond(g, { t = "phase", phase = "main1", who = "me" }) end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { where = "field", who = "both", kind = "monster" }, n = { min = 1, max = 99, all = true } } }) end }
end)

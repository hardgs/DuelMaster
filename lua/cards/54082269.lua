-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(54082269, "Blackwing Full Armor Master", function(c)
  c:ignition{ range = { "monster" }, description = "You can destroy all monsters on the field that have a Wedge Counter.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "phase", phase = "end", who = "me" }) and kit.check_cond(g, { t = "phase", phase = "end", who = "me" }) end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { where = "field", who = "both", kind = "monster" }, n = { min = 1, max = 99, all = true } } }) end }
end)

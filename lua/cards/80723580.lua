-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(80723580, "Giant Trap Hole", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Destroy all monsters on the field.", condition = function(g) return kit.check_cond(g, { t = "event", event = "special_summoned" }) end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { where = "field", who = "both", kind = "monster" }, n = { min = 1, max = 99, all = true } } }) end }
end)

-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(73275815, "Link Hole", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Destroy monsters your opponent controls, up to the number of Link-3 or higher monsters you control.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "control", who = "me", filter = { where = "field", who = "both", kind = "monster" }, n = { min = 4, max = 4 } }) end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "cards", who = "me", where = "monster", filter = { where = "field", who = "me", kind = "monster" }, n = { min = 3, max = 3 } } }) end }
end)

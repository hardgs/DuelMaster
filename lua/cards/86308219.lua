-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(86308219, "Harpie Lady Phoenix Formation", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "destroy those targets", condition = function(g) return kit.check_cond(g, { t = "control", who = "me", filter = { where = "field", who = "both", kind = "any", names = { "harpie lady" } }, n = { min = 3, max = 99, minOnly = true } }) end, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "me", filter = { where = "field", who = "me", kind = "monster", names = { "harpie lady" } } }) end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)

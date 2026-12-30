-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(5479217, "Jurrac Impact", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Destroy all cards on the field.", condition = function(g) return kit.check_cond(g, { t = "control", who = "me", filter = { where = "field", who = "both", kind = "monster", race = "Dinosaur", atkMin = 2500 }, n = { min = 1, max = 1 } }) end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "field", filter = { where = "field", who = "both", kind = "any" }, n = { min = 1, max = 99, all = true } } }) end }
end)

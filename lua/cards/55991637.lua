-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(55991637, "Dragon's Gunfire", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Inflict 800 damage to your opponent.", condition = function(g) return kit.check_cond(g, { t = "control", who = "me", filter = { where = "field", who = "both", kind = "monster", race = "Dragon" }, n = { min = 1, max = 1 } }) end, operation = function(g) kit.op(g, { op = "damage", n = 800, who = "opponent" }) end }
  c:activate{ range = { "hand" }, description = "destroy that target.", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "both", filter = { where = "field", who = "both", kind = "monster" } }) end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)

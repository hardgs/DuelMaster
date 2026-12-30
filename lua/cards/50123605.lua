-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(50123605, "Heavy Cavalry of the Indestructible Insects", function(c)
  c:ignition{ range = { "monster" }, description = "banish them.", limit = { count = 1, per = "turn", scope = "name" }, target = function(g) return kit.target(g, { t = "target", n = { min = 2, max = 2 }, where = "field", who = "me", filter = { where = "field", who = "me", kind = "monster", race = "Insect" } }) end, operation = function(g) kit.op(g, { op = "banish", sel = { t = "target" }, faceDown = false }) end }
end)

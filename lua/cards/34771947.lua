-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(34771947, "Labyrinth Wall Shadow", function(c)
  c:ignition{ range = { "monster" }, description = "destroy it.", condition = function(g) return kit.check_cond(g, { t = "phase", phase = "battle", who = "opponent" }) and kit.check_cond(g, { t = "phase", phase = "battle", who = "opponent" }) end, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "opponent", filter = { where = "field", who = "opponent", kind = "monster" } }) end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)

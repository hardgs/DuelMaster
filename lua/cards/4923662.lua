-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(4923662, "Chaos Burst", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "destroy that target", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "both", filter = { where = "field", who = "both", kind = "monster" } }) end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) kit.op(g, { op = "damage", n = 1000, who = "opponent" }) end }
end)

-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(99590524, "Treacherous Trap Hole", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "destroy those targets.", condition = function(g) return kit.check_cond(g, { t = "control", who = "me", filter = { where = "grave", who = "me", kind = "monster" }, n = { min = 0, max = 0 } }) end, target = function(g) return kit.target(g, { t = "target", n = { min = 2, max = 2 }, where = "field", who = "both", filter = { where = "field", who = "both", kind = "monster" } }) end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)

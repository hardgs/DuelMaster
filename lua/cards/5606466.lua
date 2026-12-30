-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(5606466, "D.D. Trap Hole", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "destroy those targets", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "me", filter = { where = "field", who = "me", kind = "monster" } }) end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) kit.op(g, { op = "banish", sel = { t = "target" }, faceDown = false }) end }
end)

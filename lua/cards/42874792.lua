-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(42874792, "Wind-Up Rabbit", function(c)
  c:quick{ range = { "monster" }, speed = 2, description = "banish it until your next Standby Phase.", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "me", filter = { where = "field", who = "me", kind = "monster", attribute = "WIND", names = { "wind-up" } } }) end, operation = function(g) kit.op(g, { op = "banish", sel = { t = "target" }, faceDown = false }) end }
end)

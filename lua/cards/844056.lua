-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(844056, "Red Arrows", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "banish them until the End Phase.", limit = { count = 1, per = "turn", scope = "name" }, target = function(g) return kit.target(g, { t = "target", n = { min = 0, max = 2 }, where = "field", who = "both", filter = { where = "field", who = "both", kind = "monster", faceUp = true } }) end, operation = function(g) kit.op(g, { op = "banish", sel = { t = "target" }, faceDown = false }) end }
end)

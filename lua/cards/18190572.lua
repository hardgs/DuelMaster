-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(18190572, "Micro Ray", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "that target's DEF becomes 0 until the end of this turn.", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "both", filter = { where = "field", who = "both", kind = "monster", faceUp = true } }) end, operation = function(g) kit.op(g, { op = "setStat", sel = { t = "target" }, key = "def", value = 0 }) end }
end)

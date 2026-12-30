-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(5758500, "Soul Release", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "banish them.", target = function(g) return kit.target(g, { t = "target", n = { min = 0, max = 5 }, where = "grave", who = "both", filter = { where = "grave", who = "both", kind = "monster" } }) end, operation = function(g) kit.op(g, { op = "banish", sel = { t = "target" }, faceDown = false }) end }
end)

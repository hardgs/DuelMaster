-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(42548470, "Weights & Zenmaisures", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "you can draw 1 card.", target = function(g) return kit.target(g, { t = "target", n = { min = 2, max = 2 }, where = "field", who = "me", filter = { where = "field", who = "me", kind = "monster", faceUp = true, attribute = "WIND", names = { "wind-up" } } }) end, operation = function(g) kit.op(g, { op = "draw", n = 1, who = "me" }) end }
end)

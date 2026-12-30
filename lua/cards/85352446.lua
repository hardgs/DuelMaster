-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(85352446, "Attention!", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "destroy all face-up monsters on the field with a different Level than it.", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "opponent", filter = { where = "field", who = "opponent", kind = "monster", faceUp = true, levelMax = 5 } }) end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { where = "field", who = "both", kind = "monster", faceUp = true }, n = { min = 1, max = 99, all = true } } }) end }
end)

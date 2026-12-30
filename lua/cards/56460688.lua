-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(56460688, "Different Dimension Gate", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "banish those targets.", operation = function(g) kit.op(g, { op = "banish", sel = { t = "target" }, faceDown = false }) end }
end)

-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(44046281, "Dimension Gate", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "banish that target face-up.", operation = function(g) kit.op(g, { op = "banish", sel = { t = "target" }, faceDown = false }) end }
end)

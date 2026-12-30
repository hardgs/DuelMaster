-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(75286621, "Invoked Mechaba", function(c)
  c:ignition{ range = { "monster" }, description = "negate the activation", operation = function(g) kit.op(g, { op = "negate", destroy = false }) kit.op(g, { op = "banish", sel = { t = "target" }, faceDown = false }) end }
end)

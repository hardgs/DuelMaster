-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(27927359, "Harpie Lady 2", function(c)
  c:ignition{ range = { "monster" }, description = "Negate the effects of Flip monsters this card destroys by battle.", operation = function(g) kit.op(g, { op = "negate", destroy = false }) end }
end)

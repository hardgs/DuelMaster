-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(88619463, "Sorcerer of Dark Magic", function(c)
  c:quick{ range = { "monster" }, description = "You can negate the activation", operation = function(g) kit.op(g, { op = "negate", destroy = false }) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)

-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(24838456, "Vanity's Call", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Negate the activation and effects of all other cards in the same Chain, and destroy them.", operation = function(g) kit.op(g, { op = "negate", destroy = false }) end }
end)

-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(87313164, "Oh F!sh!", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "negate the activation and destroy it.", operation = function(g) kit.op(g, { op = "negate", destroy = false }) end }
end)

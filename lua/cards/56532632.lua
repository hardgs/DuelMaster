-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(56532632, "Chivalry", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Negate the activation and destroy that card.", operation = function(g) kit.op(g, { op = "negate", destroy = false }) end }
end)

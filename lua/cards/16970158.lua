-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(16970158, "Call of the Grave", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Negate the effect of that \"Monster Reborn\".", operation = function(g) kit.op(g, { op = "negate", destroy = false }) end }
end)

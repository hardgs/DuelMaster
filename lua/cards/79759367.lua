-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(79759367, "Madolche Nights", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Negate the activation, then if you control \"Madolche Puddingcess\"", operation = function(g) kit.op(g, { op = "negate", destroy = false }) end }
end)

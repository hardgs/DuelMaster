-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(80678380, "Snake Deity's Command", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Negate the activation and effect of an opponent's Spell Card, and destroy it.", operation = function(g) kit.op(g, { op = "negate", destroy = false }) end }
end)

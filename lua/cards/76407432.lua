-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(76407432, "Assault Counter", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Negate the activation of a Spell Card, Trap Card, or Effect Monster's effect and destroy it.", operation = function(g) kit.op(g, { op = "negate", destroy = false }) end }
end)

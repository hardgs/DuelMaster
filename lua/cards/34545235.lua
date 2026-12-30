-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(34545235, "Iron Core Luster", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Negate the activation of your opponent's Spell or Trap Card, and destroy it.", operation = function(g) kit.op(g, { op = "negate", destroy = false }) end }
end)

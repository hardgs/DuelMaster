-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(2926176, "Curse of Royal", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Negate the activation and the effect of a Spell or Trap Card that includes the effect of destroying 1 Spell or Trap Card and destroy it.", operation = function(g) kit.op(g, { op = "negate", destroy = false }) end }
end)

-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(10069180, "Spell-Stopping Statute", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Negate the activation and the effect of the card and destroy it.", operation = function(g) kit.op(g, { op = "negate", destroy = false }) end }
end)

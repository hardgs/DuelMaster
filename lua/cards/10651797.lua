-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(10651797, "Swallow Flip", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Negate the activation of an Effect Monster's effect that activates when a monster is Special Summoned (including itself), and destroy it.", operation = function(g) kit.op(g, { op = "negate", destroy = false }) end }
end)

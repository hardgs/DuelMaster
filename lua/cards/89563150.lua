-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(89563150, "Shining Silver Force", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Negate the activation of that card and destroy it and all face-up Spell and Trap Cards your opponent controls.", operation = function(g) kit.op(g, { op = "negate", destroy = false }) end }
end)

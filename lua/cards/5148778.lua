-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(5148778, "Starving Venom Wing Dragon", function(c)
  c:ignition{ range = { "monster" }, description = "You can place this card in your Pendulum Zone.", operation = function(g) kit.op(g, { op = "pendulumSet", sel = { t = "self" } }) end }
end)

-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(7127502, "Lector Pendulum, the Dracoverlord", function(c)
  c:ignition{ range = { "spell" }, description = "Negate the effects of face-up Pendulum Monsters while your opponent controls them.", operation = function(g) kit.op(g, { op = "negate", destroy = false }) end }
end)

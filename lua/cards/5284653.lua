-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(5284653, "Evilswarm Obliviwisp", function(c)
  c:ignition{ range = { "monster" }, description = "Negate the effects of that monster (including in the Graveyard).", operation = function(g) kit.op(g, { op = "negate", destroy = false }) end }
end)

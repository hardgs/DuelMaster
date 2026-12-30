-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(34717238, "Pulling the Rug", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Negate the activation and effect of an Effect Monster whose effect activated when a monster was Normal Summoned (even itself), and destroy that Effect Monster.", operation = function(g) kit.op(g, { op = "negate", destroy = false }) end }
end)

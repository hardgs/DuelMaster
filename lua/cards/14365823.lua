-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(14365823, "Trickstar Divaridis", function(c)
  c:ignition{ range = { "monster" }, description = "You can inflict 200 damage to your opponent.", operation = function(g) kit.op(g, { op = "damage", n = 200, who = "opponent" }) kit.op(g, { op = "damage", n = 200, who = "opponent" }) end }
end)

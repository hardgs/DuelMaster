-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(30757396, "Blood Mefist", function(c)
  c:ignition{ range = { "monster" }, description = "You can inflict 300 damage to your opponent for each card your opponent controls.", operation = function(g) kit.op(g, { op = "damage", n = 300, who = "opponent" }) kit.op(g, { op = "damage", n = 300, who = "opponent" }) end }
end)

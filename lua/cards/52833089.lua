-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(52833089, "Black Thunder", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Inflict 400 damage to your opponent for each card your opponent controls.", operation = function(g) kit.op(g, { op = "damage", n = 400, who = "opponent" }) end }
end)

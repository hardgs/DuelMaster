-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(8628798, "D.D. Dynamite", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Inflict 300 damage to your opponent for each of their removed from play cards.", operation = function(g) kit.op(g, { op = "damage", n = 300, who = "opponent" }) end }
end)

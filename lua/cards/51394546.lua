-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(51394546, "Cemetary Bomb", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Inflict 100 damage to your opponent for each card in their Graveyard.", operation = function(g) kit.op(g, { op = "damage", n = 100, who = "opponent" }) end }
end)

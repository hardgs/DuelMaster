-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(27053506, "Secret Barrel", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Inflict 200 damage to your opponent for each card in their hand and for each card they control.", operation = function(g) kit.op(g, { op = "damage", n = 200, who = "opponent" }) end }
end)

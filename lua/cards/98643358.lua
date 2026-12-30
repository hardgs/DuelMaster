-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(98643358, "Diamond Dust", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "inflict 500 damage to your opponent for each WATER monster destroyed and sent to the Graveyard by this effect.", operation = function(g) kit.op(g, { op = "damage", n = 500, who = "opponent" }) end }
end)

-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(71456737, "Battlewasp - Sachi the Ceremonial Bow", function(c)
  c:ignition{ range = { "monster" }, description = "You can inflict 100 damage to your opponent for each of your banished \"Battlewasp\" monsters.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "damage", n = 100, who = "opponent" }) end }
end)

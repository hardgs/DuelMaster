-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(77098449, "Galaxy Wave", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Inflict 500 damage to your opponent.", operation = function(g) kit.op(g, { op = "damage", n = 500, who = "opponent" }) end }
end)

-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(20264508, "Thunder Short", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Inflict 400 damage to your opponent for each monster they control.", operation = function(g) kit.op(g, { op = "damage", n = 400, who = "opponent" }) end }
end)

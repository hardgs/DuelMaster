-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(21908319, "Kozaky's Self-Destruct Button", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Inflict 1000 damage to the player who destroyed this Set card.", operation = function(g) kit.op(g, { op = "damage", n = 1000, who = "opponent" }) end }
end)

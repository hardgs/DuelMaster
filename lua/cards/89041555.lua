-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(89041555, "Blast Held by a Tribute", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "and if you do, inflict 1000 damage to your opponent.", operation = function(g) kit.op(g, { op = "damage", n = 1000, who = "opponent" }) end }
end)

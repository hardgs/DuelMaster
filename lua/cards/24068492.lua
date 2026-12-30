-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(24068492, "Just Desserts", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Inflict 500 damage to your opponent for each monster they control.", operation = function(g) kit.op(g, { op = "damage", n = 500, who = "opponent" }) end }
end)

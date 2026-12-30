-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(77859858, "Destructive Draw", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "inflict 3000 damage to the player who controlled it.", operation = function(g) kit.op(g, { op = "damage", n = 3000, who = "opponent" }) end }
end)

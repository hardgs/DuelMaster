-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(32835363, "Cracking", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Inflict 800 damage to the owner of the monster(s).", operation = function(g) kit.op(g, { op = "damage", n = 800, who = "opponent" }) end }
end)

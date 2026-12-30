-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(83675475, "Token Feastevil", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "and if you do, inflict 300 damage to your opponent for each Token destroyed.", operation = function(g) kit.op(g, { op = "damage", n = 300, who = "opponent" }) end }
end)

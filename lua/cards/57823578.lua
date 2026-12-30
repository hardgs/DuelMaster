-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(57823578, "Simorgh Sky Battle", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "and if you do, take 500 damage for each card returned to the hand, then inflict damage to your opponent equal to the damage you took.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "damage", n = 500, who = "me" }) end }
end)

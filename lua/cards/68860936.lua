-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(68860936, "Tindangle Angel", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 Flip monster from your hand or GY in face-down Defense Position, except \"Tindangle Angel\", then, if it is your opponent's Battle Phase, end the Battle Phase.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "negateAttack" }) end }
end)

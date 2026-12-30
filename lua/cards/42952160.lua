-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(42952160, "Split Mirror of the Underworld", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Special Summon 1 monster from your GY, with ATK less than or equal to the damage, and if you do, end the Battle Phase after the Damage Step.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "negateAttack" }) end }
end)

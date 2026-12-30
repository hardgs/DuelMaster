-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(20590784, "Stardust Re-Spark", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Negate the attack", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "negateAttack" }) kit.op(g, { op = "draw", n = 1, who = "me" }) end }
end)

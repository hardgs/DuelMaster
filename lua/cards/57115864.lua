-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(57115864, "Lumenize", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "negate the attack, and 1 face-up LIGHT monster you control gains ATK equal to that target's ATK, until your next End Phase.", condition = function(g) return kit.check_cond(g, { t = "attack", who = "opponent" }) end, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "both", filter = { where = "field", who = "both", kind = "monster" } }) end, operation = function(g) kit.op(g, { op = "negateAttack" }) end }
end)

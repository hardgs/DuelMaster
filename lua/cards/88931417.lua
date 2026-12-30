-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(88931417, "Gatling Ogre", function(c)
  c:ignition{ range = { "monster" }, description = "inflict 800 damage to your opponent for each card sent to the GY", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "damage", n = 800, who = "opponent" }) end }
  c:quick{ range = { "monster" }, speed = 2, description = "You can inflict 500 damage to your opponent for each Attack Position monster they control, then end the Battle Phase.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "chain" }) end, operation = function(g) kit.op(g, { op = "negateAttack" }) end }
end)

-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(80538728, "Wind-Up Knight", function(c)
  c:ignition{ range = { "monster" }, description = "You can negate the attack.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "negateAttack" }) end }
end)

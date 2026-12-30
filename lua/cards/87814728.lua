-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(87814728, "Magnet Warrior Sigma Minus", function(c)
  c:ignition{ range = { "monster" }, description = "You can negate that attack.", limit = { count = 1, per = "turn", scope = "name", group = "shared" }, operation = function(g) kit.op(g, { op = "negateAttack" }) end }
end)

-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(2625939, "Spool Code", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Negate the attack, then", condition = function(g) return kit.check_cond(g, { t = "attack", who = "opponent" }) end, operation = function(g) kit.op(g, { op = "negateAttack" }) end }
end)

-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(24590232, "King's Consonance", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Negate the attack", condition = function(g) return kit.check_cond(g, { t = "attack", who = "opponent" }) end, operation = function(g) kit.op(g, { op = "negateAttack" }) end }
end)

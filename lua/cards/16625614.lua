-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(16625614, "Dark Sanctuary", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "negate the attack, and if you do, inflict damage to your opponent equal to half the current ATK of that opponent's monster.", condition = function(g) return kit.check_cond(g, { t = "attack", who = "opponent" }) end, operation = function(g) kit.op(g, { op = "negateAttack" }) end }
end)

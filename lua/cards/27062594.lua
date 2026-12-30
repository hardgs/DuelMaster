-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(27062594, "The Door of Destiny", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Negate the attack, then Special Summon this card as an Effect Monster (Fiend-Type/LIGHT/Level 1/ATK 0/DEF 0).", condition = function(g) return kit.check_cond(g, { t = "attack", who = "opponent" }) end, operation = function(g) kit.op(g, { op = "negateAttack" }) kit.op(g, { op = "damage", n = 500, who = "opponent" }) end }
end)

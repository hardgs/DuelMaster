-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(86673403, "Angelechy Seneschal", function(c)
  c:quick{ range = { "monster" }, speed = 2, description = "Negate that attack, and if you do, give control of this card to your opponent.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "chain" }) end, operation = function(g) kit.op(g, { op = "negateAttack" }) end }
end)

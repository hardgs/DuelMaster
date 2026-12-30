-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(101404022, "White-Horned Buster Dragon", function(c)
  c:quick{ range = { "monster" }, speed = 2, description = "negate the activation, then this card gains 600 ATK.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "chain", who = "opponent", kind = "spell" }) end, operation = function(g) kit.op(g, { op = "negate", destroy = false }) end }
end)

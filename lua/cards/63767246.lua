-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(63767246, "Number 38: Hope Harbinger Dragon Titanic Galaxy", function(c)
  c:quick{ range = { "monster" }, speed = 2, description = "You can negate that effect, and if you do, attach that card to this card as material.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "chain", kind = "spell" }) end, operation = function(g) kit.op(g, { op = "addProp", sel = { t = "target" }, prop = "negated_effects", dur = "end_turn" }) end }
end)

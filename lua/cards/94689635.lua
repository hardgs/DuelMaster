-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(94689635, "Herald of Purple Light", function(c)
  c:quick{ range = { "monster" }, speed = 2, description = "negate the activation", condition = function(g) return kit.check_cond(g, { t = "chain", who = "opponent", kind = "trap" }) end, operation = function(g) kit.op(g, { op = "negate", destroy = false }) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)

-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(80071763, "Dark Balter the Terrible", function(c)
  c:quick{ range = { "monster" }, speed = 2, description = "negate the effect by paying 1000 Life Points.", condition = function(g) return kit.check_cond(g, { t = "chain", kind = "spell" }) end, operation = function(g) kit.op(g, { op = "negate", destroy = false }) end }
end)

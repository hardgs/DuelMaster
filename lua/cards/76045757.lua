-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(76045757, "Dark Sacrifice", function(c)
  c:activate{ range = { "set" }, speed = 3, description = "Negate the effect", condition = function(g) return kit.check_cond(g, { t = "chain", who = "opponent" }) end, operation = function(g) kit.op(g, { op = "negate", destroy = false }) end }
end)

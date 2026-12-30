-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(96404912, "Recall", function(c)
  c:activate{ range = { "set" }, speed = 3, description = "Your opponent draws 1 card", condition = function(g) return kit.check_cond(g, { t = "chain", who = "opponent", kind = "monster" }) end, operation = function(g) kit.op(g, { op = "draw", n = 1, who = "opponent" }) kit.op(g, { op = "negate", destroy = true }) end }
end)

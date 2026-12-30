-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(66247039, "Mind Mirror Force", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Negate the effects of as many face-up cards your opponent controls as possible", condition = function(g) return kit.check_cond(g, { t = "control", who = "opponent", filter = { where = "field", who = "both", kind = "any", faceUp = true }, n = { min = 5, max = 99, minOnly = true } }) end, operation = function(g) kit.op(g, { op = "negate", destroy = false }) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)

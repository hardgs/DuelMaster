-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(52417194, "Heavy Slump", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "draw 2 cards.", condition = function(g) return kit.check_cond(g, { t = "control", who = "opponent", filter = { where = "field", who = "both", kind = "any" }, n = { min = 8, max = 99, minOnly = true } }) end, operation = function(g) kit.op(g, { op = "draw", n = 2, who = "me" }) end }
end)

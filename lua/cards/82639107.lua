-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(82639107, "Convert Contact", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "draw 2 cards.", condition = function(g) return kit.check_cond(g, { t = "control", who = "me", filter = { where = "field", who = "both", kind = "monster" }, n = { min = 0, max = 0 } }) end, operation = function(g) kit.op(g, { op = "draw", n = 2, who = "me" }) end }
end)

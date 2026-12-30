-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(53666449, "Minerva, Scholar of the Sky", function(c)
  c:quick{ range = { "monster" }, speed = 2, description = "add 1 Counter Trap with a different name from your GY to your hand.", condition = function(g) return kit.check_cond(g, { t = "chain", kind = "trap" }) end, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "grave", filter = { where = "grave", who = "me", kind = "monster", exclude = "gy" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)

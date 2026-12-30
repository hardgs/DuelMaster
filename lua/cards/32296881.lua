-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(32296881, "Bountiful Artemis", function(c)
  c:quick{ range = { "monster" }, speed = 2, description = "draw 1 card.", condition = function(g) return kit.check_cond(g, { t = "chain", kind = "trap" }) end, operation = function(g) kit.op(g, { op = "draw", n = 1, who = "me" }) end }
end)

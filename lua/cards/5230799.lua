-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(5230799, "Magical Musketeer Kidbrave", function(c)
  c:quick{ range = { "monster" }, speed = 2, description = "draw 2 cards.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "chain", kind = "spell" }) end, operation = function(g) kit.op(g, { op = "draw", n = 2, who = "me" }) end }
end)

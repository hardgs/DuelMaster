-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(20788863, "Salamangreat Gift", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "draw 1 card.", operation = function(g) kit.op(g, { op = "draw", n = 1, who = "me" }) end }
  c:activate{ description = "draw 2 cards.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "control", who = "me", filter = { where = "field", who = "both", kind = "monster", names = { "salamangreat" }, isLink = true }, n = { min = 1, max = 1 } }) end, operation = function(g) kit.op(g, { op = "draw", n = 2, who = "me" }) end }
end)

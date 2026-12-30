-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(93655221, "Shield Handler", function(c)
  c:activate{ range = { "set" }, speed = 3, description = "negate the effects of your opponent's targeted monster", condition = function(g) return kit.check_cond(g, { t = "chain", kind = "monster" }) end, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "both", filter = { where = "field", who = "both", kind = "monster", isLink = true } }) end, operation = function(g) kit.op(g, { op = "negate", destroy = false }) end }
end)

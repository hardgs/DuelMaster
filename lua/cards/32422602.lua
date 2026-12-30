-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(32422602, "Ancient Warriors - Ingenious Zhuge Kong", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon it.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "attack" }) end }
  c:quick{ range = { "monster" }, speed = 2, description = "negate the activation.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "chain", kind = "spell" }) end, operation = function(g) kit.op(g, { op = "negate", destroy = false }) kit.op(g, { op = "negate", destroy = false }) end }
end)

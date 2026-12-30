-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(10071151, "Lyla, Twilightsworn Enchantress", function(c)
  c:quick{ range = { "monster" }, speed = 2, description = "destroy it.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "chain", kind = "spell" }) end, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "spelltrap", who = "both", filter = { where = "spelltrap", who = "both", kind = "spelltrap", faceUp = true } }) end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) kit.op(g, { op = "mill", n = 3, who = "me" }) end }
end)

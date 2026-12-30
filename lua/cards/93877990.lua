-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(93877990, "Brotherhood of the Fire Fist - Swan", function(c)
  c:ignition{ range = { "monster" }, description = "You can inflict 200 damage to your opponent for each \"Fire Formation\" Spell/Trap you control.", operation = function(g) kit.op(g, { op = "damage", n = 200, who = "opponent" }) end }
  c:quick{ range = { "monster" }, description = "destroy it.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "phase", phase = "battle", who = "me" }) and kit.check_cond(g, { t = "phase", phase = "battle", who = "me" }) end, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "opponent", filter = { where = "field", who = "opponent", kind = "any" } }) end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)

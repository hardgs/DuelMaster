-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(45072394, "Iron Cage", function(c)
  c:ignition{ range = { "monster" }, description = "destroy this card, and if you do, Special Summon that monster to your field.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "phase", phase = "standby", who = "me" }) and kit.check_cond(g, { t = "phase", phase = "standby", who = "me" }) end, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "both", filter = { where = "grave", who = "both", kind = "monster" } }) end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "self" } }) end }
end)

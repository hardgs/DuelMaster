-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(36280194, "Backup Soldier", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "add them to your hand.", condition = function(g) return kit.check_cond(g, { t = "control", who = "me", filter = { where = "grave", who = "me", kind = "monster" }, n = { min = 5, max = 99, minOnly = true } }) end, target = function(g) return kit.target(g, { t = "target", n = { min = 0, max = 3 }, where = "grave", who = "me", filter = { where = "grave", who = "me", kind = "monster", atkMax = 1500, isEffect = true } }) end, operation = function(g) kit.op(g, { op = "toHand", sel = { t = "target" } }) end }
end)

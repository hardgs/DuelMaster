-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(60442460, "Branded Befallen", function(c)
  c:activate{ range = { "set" }, speed = 3, description = "banish it", condition = function(g) return kit.check_cond(g, { t = "chain", who = "opponent", kind = "monster" }) end, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "both", filter = { where = "grave", who = "both", kind = "monster", attribute = "LIGHT" } }) end, operation = function(g) kit.op(g, { op = "banish", sel = { t = "target" }, faceDown = false }) end }
end)

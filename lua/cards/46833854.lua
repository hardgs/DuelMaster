-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(46833854, "Fabled Topi", function(c)
  c:ignition{ range = { "monster" }, description = "destroy those targets.", condition = function(g) return kit.check_cond(g, { t = "control", who = "opponent", filter = { where = "field", who = "me", kind = "any" }, n = { min = 2, max = 99, minOnly = true } }) end, target = function(g) return kit.target(g, { t = "target", n = { min = 2, max = 2 }, where = "spelltrap", who = "opponent", filter = { where = "spelltrap", who = "opponent", kind = "spelltrap" } }) end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)

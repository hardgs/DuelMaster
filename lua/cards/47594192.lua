-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(47594192, "Three of a Kind", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "destroy those targets.", condition = function(g) return kit.check_cond(g, { t = "control", who = "me", filter = { where = "field", who = "both", kind = "monster", exclude = "tokens", isToken = true }, n = { min = 3, max = 99, minOnly = true } }) end, target = function(g) return kit.target(g, { t = "target", n = { min = 3, max = 3 }, where = "field", who = "opponent", filter = { where = "field", who = "opponent", kind = "any" } }) end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)
